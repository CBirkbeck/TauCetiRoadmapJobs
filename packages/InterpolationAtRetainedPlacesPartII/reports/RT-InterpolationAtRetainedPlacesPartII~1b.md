<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46561#issuecomment-8098329470 -->
Red team round 1 pass b (claude) of d985b2e

Verdict: accepted

**Source independence:** 9 passages compared with 2 sources (OAI26TSF, OAI26BSD), none shared beyond a five-word run forced by the fact stated ("independent of the internal scales", OAI26TSF line 19875, against 5.35); the statement of 2.13 compared with the one file of OAI26lib that could be read (OAI26lib lines 23–39): same mathematics, prose against Lean, nothing copied; largest share OAI26lib, 37 of 53 locators; contents compared with OAI26lib: its folder listing could not be read (one file of it is held), and by the README's own locators each section corresponds to one to five files of that library and Layers 3, 4 and 5 to its folders Ambient/Menu, Ambient/Supply and Ambient/Offers, an arrangement that is the filed text's, section for section, and whose order the *Needs:* lines force (3.16 → 3.17 → 3.18 → 3.19; 4.20 → 4.21 → 4.23 → 4.24 → 4.25 → 4.27; 5.28 → 5.29 → 5.30 → 5.36 → 5.31 → 5.33 → 5.34); contents compared with OAI26TSF and OAI26BSD: independent (only 5.35 and one line of 4.27 cite them).

**Research link:** The four supplies 4.27 are the formal library's form of OAI26TSF Theorem 8.19 (OpenAI, 2026), and the roadmap is the second of five parts toward OAI26TSF Theorem 15.1, which the collection's formal proofs behind ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness use; README Summary and 5.35, and OAI26TSF pp. 175 and 399.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit for the OpenAI collection (OAI26lib, with the unrefereed preprints OAI26TSF and OAI26BSD, OpenAI Math Release 2026, venue read from their running heads and the manifest). Field: number theory with nonstandard analysis, mathematics. No author's own source: the three sources name OpenAI.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. Two small corrections (C01, C02) and one format note (N01), none blocking. Every line of `packages/InterpolationAtRetainedPlacesPartII/README.md` (933 lines, 36 sections) and of `Suggested.lean` (6 declarations) was read; the filed text was compared section by section; 220 supplier citations were resolved, 34 of them (all of SimultaneousArithmeticRealization) against no text, because that roadmap has none that could be opened (Questions for the author).

Source independence: 9 passages compared with 2 sources (OAI26TSF, OAI26BSD), none shared beyond a five-word run forced by the fact stated ("independent of the internal scales", OAI26TSF line 19875, against 5.35); the statement of 2.13 compared with the one file of OAI26lib that could be read (OAI26lib lines 23–39): same mathematics, prose against Lean, nothing copied; largest share OAI26lib, 37 of 53 locators; contents compared with OAI26lib: its folder listing could not be read (one file of it is held), and by the README's own locators each section corresponds to one to five files of that library and Layers 3, 4 and 5 to its folders Ambient/Menu, Ambient/Supply and Ambient/Offers, an arrangement that is the filed text's, section for section, and whose order the *Needs:* lines force (3.16 → 3.17 → 3.18 → 3.19; 4.20 → 4.21 → 4.23 → 4.24 → 4.25 → 4.27; 5.28 → 5.29 → 5.30 → 5.36 → 5.31 → 5.33 → 5.34); contents compared with OAI26TSF and OAI26BSD: independent (only 5.35 and one line of 4.27 cite them).

Research link: The four supplies 4.27 are the formal library's form of OAI26TSF Theorem 8.19 (OpenAI, 2026), and the roadmap is the second of five parts toward OAI26TSF Theorem 15.1, which the collection's formal proofs behind ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness use; README Summary and 5.35, and OAI26TSF pp. 175 and 399.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit for the OpenAI collection (OAI26lib, with the unrefereed preprints OAI26TSF and OAI26BSD, OpenAI Math Release 2026, venue read from their running heads and the manifest). Field: number theory with nonstandard analysis, mathematics. No author's own source: the three sources name OpenAI.

## C01 — The bound ht_k + rebate ≤ ht_x of 4.24(vi) is the kernel clause of Grading, not what the cited section on reveals states

An implementer who opens the cited section for the step that 4.24(vi) and, through it, 4.25(ii) and 4.27(iv) rest on finds a weaker inequality there. In the route of 4.24(vi) (line 553) and in the supplier contract of PressureLawsAndTaggedPacketsPartXI (line 919) the bound "ht_k + rebate ≤ ht_x" is given to PressureLawsAndTaggedPacketsPartXI §1.2(a). At its open head that clause states, for a reveal (k, r), liquid_k(t) + r ≤ liquid_x(t) and so ht_k + r ≤ ht_x, where r is the real of the reveal, obtained "at the empty request, whose rebate is 0" (its route for (a)); it has no term for the rebate of a request. The bound with rebate_a(x, f) for every request a is the kernel clause of Grading, PressureLawsAndTaggedPackets §2.3: liquid_k(t) + r + rebate_a(x, f) + wt·Σ_σ d_σ·H_x(f) ≤ liquid_x(σ ↦ t_σ + exact(d_σ, f)); at t = 0 and d = 0, with r ≥ 0 and the monotonicity clause of the same section, it gives ht_k + rebate_a(x, f) ≤ ht_x. A reveal is by definition a kernel in the sense of that clause, and §2.3 is already on the *Needs:* line of 4.24, so nothing is unsupported. The smallest change: in the route of 4.24(vi) write "ht_k + rebate ≤ ht_x (the kernel clause of PressureLawsAndTaggedPackets §2.3, for the reveal of PressureLawsAndTaggedPacketsPartXI §1.2(a))", and in the contract of PressureLawsAndTaggedPacketsPartXI §1.2 write "ht_k + r ≤ ht_x", moving the rebate to the entry of PressureLawsAndTaggedPackets §2.3 ("with its image, kernel and block clauses; the kernel clause carries the rebate of a request").

## C02 — The Check "ℚ" of 1.2 evaluates a scenery at an empty set of primes, which no scenery has

In the Checks of 1.2 (line 120) the sentence "for primes = ∅, retain = ∅ and the bound #retain·wt_K ≤ l holds for every l ≥ 0" speaks of retain and l, which belong to a scenery, but 1.2(a) asks the set primes to contain the marked prime q, so it is never empty. The computation is right for the clause (c), which allows Π = ∅ (0·[K : ℚ] = 0 places). Say "for Π = ∅ in (c), there is no place", or drop the half sentence.

## N01 — Two *Needs:* lines omit a section of this roadmap that the statement names

5.34 uses showing(v), defined in 1.8, and 5.33 uses raw(v) of 1.1; neither id is on the section's *Needs:* line (both are reached through 5.28 and 5.29, so no order changes). Adding 1.8 to 5.34 and 1.1 to 5.33, and to the Dependencies paragraph of Layer 5, would let a reader find them.

## Questions for the author

- SimultaneousArithmeticRealization (dials, stages, theaters, SKUs, items, Supply, shows, houses, Audience, hosts, Hospitality, Score, Uniform: §§1.1, 1.2, 2.7–2.9, 3.12–3.15, 4.16, 4.17) has no text I could open: it is not on main, not among the open roadmap pull requests, not in the merge order, and its folder on the board holds its filed text and two reviews of its design (both asking for changes) but no design. The ids cited here agree with those the later of these reviews names (2.7, 2.9, 3.12, 3.15(c)–(e), 4.16(a)–(c), 4.17(a)–(d)). Does every statement the routes take from it (N, n ≥ 10^6 and the clauses of a dial in §2.7; base = n·#D/ρ in §3.12(b); Score = Laws ∧ Harvest ∧ Packets(P, K0/10^8) in §4.17(a); Uniform only over Galois fields with a square root of −1) stand in that design as cited? What stopped me: the text is not in the checkout. 34 rows of the table below are open for this reason.
- 5.35 says that OAI26TSF Theorem 8.19 has "colours and orders per record". I read the records of its Section 8.2.1 (OAI26TSF lines 8527–8528: a band with 0 < λ ≤ .61, a colour in Gal(K/ℚ), a positive integer order) and the theorem (line 8643); I did not check the claim that its entropy and height terms "become bill and 2D·e^(−N)" beyond the displayed ε∗ = exp(−n^.25) and n^(−.5).

## Verified sound

Counts: 6 declarations read; 36 sections (all bold targets) read; 11 source locators verified with their printed pages; all 32 Checks and the 4 convention witnesses recomputed or read against their supplier; 220 supplier citations resolved (186 found at an open head, on main or in a board design, 148 of them with the body compared; 34 open, above); 7 library declarations opened at the pins.

**Suggested.lean, declaration by declaration** (no `variable` block; every binder is in the signature; the elaborated types agree with the signatures written; no `set_option`, no sorry'd data, one `sorry`, in the theorem).

| Declaration | Context | Values computed | README |
| --- | --- | --- | --- |
| `rowSumSize` | number field K, `Fintype m`, `Fintype n`; value in `NNReal` | m empty: sup over the empty set = 0; (1, i) over ℚ(i): 2; the column (1; i): 1 | RestrictionSpacesOfStations §1.20 at its head, same body |
| `logHouse` | number field K | logHouse 0 = logHouse 1 = log 1 = 0; logHouse 2 = 0.6931 | §1.1 there; `house(d)` of 4.22 |
| `rowHt` | as `rowSumSize` | rowHt (1/2) = log max(1, 1/2) = 0; rowHt (2) = 0.6931 | §1.1 there |
| `Clears` | as above | b = 0 excluded; over ℚ, b clears (1/2) only if 2 divides b, least level log 2 | §1.2 there, same five conjuncts |
| `commonPrice` | index type α unconstrained | α empty: the set of levels is ℝ, not bounded below, `sInf` = 0; α finite nonempty: the set is nonempty, closed upward, bounded below by 0, so `commonPrice A < r` gives a level below r | §1.2 there |
| `finite_setOf_commonPrice_lt` | `[Finite σ] [Fintype ι] [Fintype κ]`, universes free | r ≤ 0, σ nonempty: empty set; σ empty or ι empty or κ empty: at most one family; K = ℚ, one-point types, r = 1: b ∈ {±1, ±2}, b·a ∈ {0, ±1, ±2}, a ∈ {0, ±1, ±2, ±1/2}, 7 families; σ = ℕ would give 3^ℕ families of price 0, so `Finite σ` is needed and present | 3.19(a), same generality |

One-tactic probe: the theorem does not follow from one library lemma (it needs the clearing scalar of a family, `NumberField.Embeddings.finite_of_norm_le` twice and a quotient argument); the five definitions are those its statement needs and no more; nothing is padding. Headlines: premises 2.13, finite menus 3.19(a), Retail 3.18–3.19(b)–(c), the four supplies 4.27, stock at a playhouse 5.31 with 5.36, 5.32, 5.34. Only 3.19(a) is statable at the pins; the docstring names the others with the carriers they lack, and I found none of those carriers (internal types, dials, desks, SKUs) in the pinned libraries. The count 1.2(c) is statable but is one application of `NumberField.Embeddings.card` per prime, rightly left to the README.

**Library declarations at the pins**: `NumberField.Embeddings.card` and `NumberField.Embeddings.finite_of_norm_le` (Mathlib/NumberTheory/NumberField/InfinitePlace/Embeddings.lean; the second under `[NormedField A] [IsAlgClosed A] [NormedAlgebra ℚ A]`, as the contract says), `PadicComplex.isAlgClosed` and `PadicComplex.charZero` (Mathlib/NumberTheory/Padics/Complex.lean), `IsGalois.card_aut_eq_finrank` (Mathlib/FieldTheory/Galois/Basic.lean), `TauCeti.finite_setOf_absMulHeight₁_le` and `TauCeti.mahlerMeasure_eq_absMulHeight₁_pow` (TauCeti/NumberTheory/Height/Absolute.lean): all present with the hypotheses stated.

**Adversarial pass** (values recomputed here).

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1, order of the scales | indices 2, 3, 4·10^8 against K − 1 = 509999999; 6·10^8, 7·10^8 against K + 1 | QS_i increasing; 1 ≺_(Q_(K−1)) Slack_i; Slack_i ≤ Slack_0 = Q_K = Ej_0; 1 ≺_(Ej_54) Q_(K+1) ≤ Q_(7·10^8) | holds, by HyperfiniteLengthCategoriesPartII §5.14(b)–(e) as its design states them | none |
| 1.2(c) and its Checks | ℚ(i) at {2, 3}; ℚ; ℚ(∛2); Π = ∅ | 2·2 = 4 places, weight 2·(1/2) = 1 per prime; prime ideals would give 1 + 1 = 2; 3·#Π; 0 | holds | C02 (label of one Check) |
| 1.6 Checks | one slot, one row, pad = 2 | poke_1 ∘ pick_1 (x_0, x_1) = (0, x_1) ≠ id; swap² = 1 | hold | none |
| 1.9, 2.11 logUnit | n = 10; x = 2 | ⌊14.427⌋ = 14, 14·log 2 = 9.704 ∈ [9, 10]; 2^14 = 16384 ≤ e^10 = 22026.5 < 2^15; ⌊2.885⌋ = 2, 2·log 2 = 1.386 ∈ [1, 2], 3·log 2 = 2.079 > 2 | hold | none |
| 2.10 | exponents of N0 = 2^(Qb/2^13) | 57/10^5 = 0.00057 ≤ 640/2^20 = 0.000610; 512/2^20 = 0.000488 < 0.00057; (2·N0^5)^(17/16) = 2.09·N0^5.3125 ≤ N0^6/2; log H = J^5·log 2 = N0^30·log 2; 64·Qb^56 ≤ 2^(6Qb/2^13) | holds; the Check on the exponent 5 holds | none |
| 2.11 | clauses of a dial | N0^(2·10^6) = 2^(2·10^6·Qb/2^13) ≤ 2^(Qb^76); bell^300000 = 2^(300000·Qb^21) ≤ 2^(Qb^76); 1000·N0^40 ≤ Ej_20; N0^200·bell^20·10^5 ≤ bell^30; W ∈ [(n − 1)/n·rolls, rolls] | holds | none |
| 2.12 | Cloud_i = exp(Slack_i) | Ej_14·Cloud_(6.4·10^8)² ≤ Cloud_(6.3·10^8) from 1 ≺_(Cloud_j) Cloud_i (i < j); Slack_(6.3·10^8) ≤ 2^(Qb/idx^(6.3·10^8)) ≤ 2^(40Qb/2^13) | holds | none |
| 2.13 against the formal statement | OAI26lib lines 23–39 | fields of Privileges and Premises; hypotheses goal, Hospitality, Uniform K0, z.K0 = ★K0, an internal u with u² = −1; WAPI an instance | the README's statement is the library's | none |
| 3.16 Check and Example | A = (1/2) over ℚ, d = 2 and d = 1; letter (2; 1) | 2y − x; act((1/2)) = 0 so form = y ≠ y − x/2; 2·1 − 2 = 0 | hold | none |
| 3.18 Check | (e_u, h_u) = (1, 1), (e_w, h_w) = (0, 0), ask (1, 1/2) | regret u = max(0, 1/2) = 1/2; regret w = max(1, −1/2) = 1 | holds | none |
| 3.19(a) Check | K = ℚ, r = 1 | log 3 = 1.0986 > 1; seven families | holds | none |
| 3.19(a) route | algebraic integer of degree e, conjugates ≤ e^r | Mahler measure ≤ e^(r·e), absolute height ≤ e^r | holds for r ≥ 0; r < 0 gives the empty set | none |
| 3.19(b) | ε = 1/4, b = 1; equal boxes | values −4, …, 4; \|x − y\| < ε | holds | none |
| 4.20 Check | D = Pad × L × Arch K, ρ = pad | base = n·pad·#L·deg/pad = n·rods = par | holds | none |
| 4.21(d), 4.23, 4.27(ii) against Part I | bill(s, n, g, N) = mℓ + N·m·e^(−g); duty, dutyB as its design §§3.12–3.13 define them | per lane D·(w − bill(·, 1)) and D·duty; over #L lanes C·(…); over D colours C·(D·w − bill(·, D)) | agree | none |
| 4.22 Checks | kit (1) over ℚ; #J = 2979, 2980; ℚ(∛2) | surcharge = log 1 + 0 + 1 = 1; curtain − g − 4 = 8 + log(#J + 1); e^8 = 2980.96; 1 + 2980 = 2981 > 2980.96; coordinates 1·#I·#L·3 against #I·C·D = 9·#I·#L | hold | none |
| 4.24(i), (iv), (v) | g = 1; m = 1 | 2 ≤ e^4; 1 + 2/e = 1.736 > e^(1/e) = 1.445; floor ≥ C·(Σu + v − bill) + C·D·W − H(output)/#I = C·(Σu + v − bill − 2D·e^(−g)) + gap | hold | none |
| 4.24(vi) | kernel clause at t = 0, d = 0 | ht_k + r + rebate ≤ ht_x | holds; the citation is C01 | C01 |
| 4.25(i) | D²·#L = C·D | h·#I·C·D·(W − m·log p + 2e^(−g)) + #I·h·m·log p·C·D = h·#I·C·D·(W + 2e^(−g)) | holds | none |
| 4.26 Check | A = 0, u = v = 0, coordinates in {−1, 0, 1} | entropy #J·C·log 3 = 1.0986·#J·C against C·(2·#J + slush) | holds | none |
| 4.27(iv) | savings save·rent in 4.25; gap ≤ rods·(boxOffice − entry) | price ≤ rods·due(y) + #primes·depth·rods·(boxOffice − entry) − Σ save·rent | the stated Backed | none |
| 5.28 and its Check | n = Q_(10^9) against Ej_75; n = Ej_74 | tix < fader^(−100)/2; 2^(−2Qb^75) > 2^(−100·Qb^76) | hold | none |
| 5.29, 5.33 Checks | band (1, 2), thickness 1 | μ = log 2 = 0.693, ν = 1/2, earn = −0.693 at x = y = 0 | hold | none |
| 5.30(a), (d), (e) | due(W, d)/n²; slush(n, s.t, 1, n·y, overhead) of Part I §2.9 | s.t·(w·μ_b + s.t·κ) on both sides; overhead + 100·log(4 + overhead + n·y + 2(n·s.t + 1)) = slop; n = 10, s.t = 1/4: m = 3, 0.05 ∈ [0, 0.1) | hold | none |
| 5.31(iv), 5.36 | factor 1; a = max(min(e, r/par), 0), b = max(p/rent, h) | fare(y) − s.t·ν·rd/2 = y·ν + coeff·self; e − a ≲ 0, b − h ≲ 0 | hold | none |
| 5.32 Check | ℚ(i) | rd = (1/2)·log 4 = log 2 = diff(2) | holds | none |

**Suppliers and order.** Every cited section id exists where its roadmap has a text (table below). The Conventions table of the family's numbers agrees with the headings of the eleven suppliers read at open heads, of DiophantineApproximationAndTranscendence on main and of the five board designs. No section cites a roadmap later in the merge order; none of the roadmaps that may not be cited is cited (the filed mention of the roadmap on linear forms in logarithms is carried as RestrictionSpacesOfStationsPartII §1.3(b), which states the comparison of coordinates with conjugates). `additions.json` is empty and no gap is declared or written. No other roadmap read states the finiteness 3.19(a), soundstages, sceneries, flyers, Retail, rollers, looms or playhouses; the five definitions of the Lean file repeat those of RestrictionSpacesOfStations in another namespace, as the README says, so no fully qualified name is declared twice.

Dependency check:

```text
depcheck: 157 roadmaps, 827 edges, 0 problem(s)
```

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at 6d21986); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); GlobalAndLocalRegisters (#9167 at e7d3cee); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPacketsPartXI (#8338 at 820666f); RestrictionSpacesOfStationsPartV (#9182 at 6bc38e1)
sections: 0 finding(s) against 0945da8743eb (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Sources.** OAI26TSF: Section 8.2 (p. 171, line 8440), Theorem 8.19 (p. 175, line 8643), Section 15.1.1 (p. 398, line 19872), Theorem 15.1 (p. 399, line 19906), Section 15.1.4 (p. 401, line 20017), the paragraph on the cancellation of the discriminant (p. 412, line 20565). OAI26BSD: Definition 3.29 (p. 50, line 2451), Definition 3.30 (p. 51, line 2480), Section 3.5.1 (p. 62, line 3054), Definition 3.42 and Proposition 3.43 (p. 63, lines 3067 and 3077). Each page is the number printed in the running head. Each line of 5.35 says what its locator holds (K standard with D, R and the row norms; e_50, e_17, e_13, e_9; the bound d^.0001 in the proof of 3.43; two and the ramified primes; places above primes up to d; log p ≤ e_12; Δ ≤ C·t·ν·log(2/λ) and Δ ≥ −μν; the mesh 1/n; Z ≥ 6tR and v·ν·(Z + C·t·log(2/λ))). No locator of the README or of a docstring is a line of an extraction or of a library file.

**Policy.** The pull request changes only the folder and its two reports; no pull-request number, process narrative, `lemma`, `set_option` or machine path in the README or the Lean file; every section has a locator (5.35 inline) and a *Needs:* line.

Filed text: 35 sections and four unnumbered paragraphs compared; departures: none (§33 is carried as corrected: F05 of the first repair of the design, whose row I checked: the clause on carts needs OffBook and PrismAPI, as 5.31 does; the theorem of §29 stands unchanged in 5.36; 1.2(c), 4.22(d) and the remark after 4.27 are additions beside the filed statements, each true by the rows above).

## Not verifiable

- The 34 citations of SimultaneousArithmeticRealization (Questions for the author).
- The statuses "proved in the collection's Lean development" of every theorem but 2.13: one file of the formal library is held (Ambient/Premises.lean, which bears out 2.13); the others could not be opened here. The statuses stay as filed.
- The bodies of 38 cited sections whose heading and subject agree with the use but which I did not compare line by line (marked in the table), among them HyperfiniteLengthCategories §§2.4–4.11, read only as headings of its board design.
- What the later parts of the family and the three RestrictionToSynchronizedIntervals parts named under Downstream consumers use: they are board packages, and consumer notes are not needs; GlobalAndLocalRegistersPartV §6.16(d) is named there for a roadmap that has no text in the checkout.

## Supplier citations

Ids named on a *Needs:* line, and, for the six suppliers a *Needs:* line names without ids, the ids its layer's Dependencies paragraph gives for the section.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RestrictionSpacesOfStations §1.4 | yes (open head) | heading and subject agree; body not compared |  |
| 1.1 | RestrictionSpacesOfStations §1.5 | yes (open head) | yes |  |
| 1.1 | RestrictionSpacesOfStations §1.6 | yes (open head) | yes |  |
| 1.1 | RestrictionSpacesOfStations §1.7 | yes (open head) | yes |  |
| 1.1 | HyperfiniteLengthCategories §2.4 | yes (board design) | heading and subject agree; body not compared |  |
| 1.1 | HyperfiniteLengthCategories §3.6 | yes (board design) | heading and subject agree; body not compared |  |
| 1.1 | HyperfiniteLengthCategoriesPartII §1.1 | yes (board design) | heading and subject agree; body not compared |  |
| 1.1 | HyperfiniteLengthCategoriesPartII §1.2 | yes (board design) | yes |  |
| 1.1 | HyperfiniteLengthCategoriesPartII §4.12 | yes (board design) | yes |  |
| 1.1 | HyperfiniteLengthCategoriesPartII §5.14 | yes (board design) | yes |  |
| 1.2 | RestrictionSpacesOfStations §1.4 | yes (open head) | heading and subject agree; body not compared |  |
| 1.2 | RestrictionSpacesOfStations §1.5 | yes (open head) | yes |  |
| 1.2 | PressureLawsAndTaggedPackets §1.1 | yes (open head) | heading and subject agree; body not compared |  |
| 1.2 | PressureLawsAndTaggedPacketsPartII §1.3 | yes (open head) | heading and subject agree; body not compared |  |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes (open head) | heading and subject agree; body not compared |  |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes (open head) | yes |  |
| 1.2 | SimultaneousArithmeticRealization §1.1 | not found: the roadmap has no text on main, at an open head or as a design in the board checkout | not checked | ids as the review of its design on the board names them |
| 1.2 | SimultaneousArithmeticRealization §2.7 | not found: the roadmap has no text on main, at an open head or as a design in the board checkout | not checked | ids as the review of its design on the board names them |
| 1.2 | SimultaneousArithmeticRealization §2.8 | not found: the roadmap has no text on main, at an open head or as a design in the board checkout | not checked | ids as the review of its design on the board names them |
| 1.2 | SimultaneousArithmeticRealization §2.9 | not found: the roadmap has no text on main, at an open head or as a design in the board checkout | not checked | ids as the review of its design on the board names them |
| 1.3 | SimultaneousFeasibilityOfPrices §1.6 | yes (open head) | yes |  |
| 1.3 | GlobalAndLocalRegisters §1.2 | yes (open head) | yes |  |
| 1.3 | GlobalAndLocalRegisters §1.3 | yes (open head) | yes |  |
| 1.3 | SimultaneousArithmeticRealization §3.12 | not found: the roadmap has no text on main, at an open head or as a design in the board checkout | not checked | ids as the review of its design on the board names them |
| 1.3 | SimultaneousArithmeticRealization §3.13 | not found: the roadmap has no text on main, at an open head or as a design in the board checkout | not checked | ids as the review of its design on the board names them |
| 1.3 | SimultaneousArithmeticRealization §3.14 | not found: the roadmap has no text on main, at an open head or as a design in the board checkout | not checked | ids as the review of its design on the board names them |
| 1.3 | SimultaneousArithmeticRealization §3.15 | not found: the roadmap has no text on main, at an open head or as a design in the board checkout | not checked | ids as the review of its design on the board names them |
| 1.3 | InterpolationAtRetainedPlaces §6.20 | yes (board design) | yes |  |
| 1.4 | HyperfiniteLengthCategories §2.5 | yes (board design) | heading and subject agree; body not compared |  |
| 1.4 | ObstructionToMixingPartIII §6.21 | yes (board design) | yes |  |
| 1.5 | GlobalAndLocalRegisters §2.5 | yes (open head) | yes |  |
| 1.5 | PressureLawsAndTaggedPackets §1.5 | yes (open head) | yes |  |
| 1.5 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes (open head) | yes |  |
| 1.5 | HyperfiniteLengthCategoriesPartII §1.2 | yes (board design) | yes |  |
| 1.5 | HyperfiniteLengthCategoriesPartII §4.12 | yes (board design) | yes |  |
| 1.5 | HyperfiniteLengthCategoriesPartV §1.1 | yes (board design) | yes |  |
| 1.5 | HyperfiniteLengthCategoriesPartV §1.2 | yes (board design) | yes |  |
| 1.6 | GlobalAndLocalRegisters §3.7 | yes (open head) | heading and subject agree; body not compared |  |
| 1.6 | GlobalAndLocalRegisters §3.8 | yes (open head) | heading and subject agree; body not compared |  |
| 1.6 | SimultaneousArithmeticRealization §2.7 | not found: the roadmap has no text on main, at an open head or as a design in the board checkout | not checked | ids as the review of its design on the board names them |
| 1.6 | SimultaneousArithmeticRealization §2.8 | not found: the roadmap has no text on main, at an open head or as a design in the board checkout | not checked | ids as the review of its design on the board names them |
| 1.6 | SimultaneousArithmeticRealization §3.14 | not found: the roadmap has no text on main, at an open head or as a design in the board checkout | not checked | ids as the review of its design on the board names them |
| 1.6 | HyperfiniteLengthCategoriesPartII §4.12 | yes (board design) | yes |  |
| 1.7 | SimultaneousFeasibilityOfPrices §1.3 | yes (open head) | yes |  |
| 1.7 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes (open head) | yes |  |
| 1.7 | GlobalAndLocalRegisters §3.9 | yes (open head) | heading and subject agree; body not compared |  |
| 1.7 | SimultaneousArithmeticRealization §1.1 | not found: the roadmap has no text on main, at an open head or as a design in the board checkout | not checked | ids as the review of its design on the board names them |
| 1.7 | SimultaneousArithmeticRealization §1.2 | not found: the roadmap has no text on main, at an open head or as a design in the board checkout | not checked | ids as the review of its design on the board names them |
| 1.7 | SimultaneousArithmeticRealization §3.13 | not found: the roadmap has no text on main, at an open head or as a design in the board checkout | not checked | ids as the review of its design on the board names them |
| 1.7 | SimultaneousArithmeticRealization §3.14 | not found: the roadmap has no text on main, at an open head or as a design in the board checkout | not checked | ids as the review of its design on the board names them |
| 1.7 | SimultaneousArithmeticRealization §3.15 | not found: the roadmap has no text on main, at an open head or as a design in the board checkout | not checked | ids as the review of its design on the board names them |
| 1.8 | GlobalAndLocalRegisters §5.15 | yes (open head) | yes |  |
| 1.8 | SimultaneousArithmeticRealization §2.7 | not found: the roadmap has no text on main, at an open head or as a design in the board checkout | not checked | ids as the review of its design on the board names them |
| 1.8 | HyperfiniteLengthCategoriesPartII §5.14 | yes (board design) | yes |  |
| 1.9 | RestrictionSpacesOfStationsPartII §1.4 | yes (open head) | heading and subject agree; body not compared |  |
| 1.9 | RestrictionSpacesOfStationsPartIII §2.7 | yes (open head) | heading and subject agree; body not compared |  |
| 1.9 | HyperfiniteLengthCategories §3.7 | yes (board design) | heading and subject agree; body not compared |  |
| 2.10 | SimultaneousFeasibilityOfPrices §1.5 | yes (open head) | yes |  |
| 2.10 | ObstructionToMixingPartIII §6.20 | yes (board design) | yes |  |
| 2.10 | HyperfiniteLengthCategories §3.7 | yes (board design) | heading and subject agree; body not compared |  |
| 2.10 | HyperfiniteLengthCategoriesPartII §1.1 | yes (board design) | heading and subject agree; body not compared |  |
| 2.10 | HyperfiniteLengthCategoriesPartII §1.2 | yes (board design) | yes |  |
| 2.10 | HyperfiniteLengthCategoriesPartII §5.14 | yes (board design) | yes |  |
| 2.10 | HyperfiniteLengthCategoriesPartV §1.1 | yes (board design) | yes |  |
| 2.11 | ObstructionToMixingPartIII §6.20 | yes (board design) | yes |  |
| 2.11 | SimultaneousArithmeticRealization §1.1 | not found: the roadmap has no text on main, at an open head or as a design in the board checkout | not checked | ids as the review of its design on the board names them |
| 2.11 | SimultaneousArithmeticRealization §2.7 | not found: the roadmap has no text on main, at an open head or as a design in the board checkout | not checked | ids as the review of its design on the board names them |
| 2.11 | HyperfiniteLengthCategories §2.5 | yes (board design) | heading and subject agree; body not compared |  |
| 2.11 | HyperfiniteLengthCategories §3.7 | yes (board design) | heading and subject agree; body not compared |  |
| 2.11 | HyperfiniteLengthCategoriesPartII §5.14 | yes (board design) | yes |  |
| 2.12 | HyperfiniteLengthCategories §3.6 | yes (board design) | heading and subject agree; body not compared |  |
| 2.12 | HyperfiniteLengthCategoriesPartII §1.2 | yes (board design) | yes |  |
| 2.12 | HyperfiniteLengthCategoriesPartII §4.12 | yes (board design) | yes |  |
| 2.12 | HyperfiniteLengthCategoriesPartII §5.14 | yes (board design) | yes |  |
| 2.13 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes |  |
| 2.13 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes (open head) | heading and subject agree; body not compared |  |
| 2.13 | SimultaneousArithmeticRealization §1.1 | not found: the roadmap has no text on main, at an open head or as a design in the board checkout | not checked | ids as the review of its design on the board names them |
| 2.13 | SimultaneousArithmeticRealization §2.7 | not found: the roadmap has no text on main, at an open head or as a design in the board checkout | not checked | ids as the review of its design on the board names them |
| 2.13 | SimultaneousArithmeticRealization §3.15 | not found: the roadmap has no text on main, at an open head or as a design in the board checkout | not checked | ids as the review of its design on the board names them |
| 2.13 | SimultaneousArithmeticRealization §4.16 | not found: the roadmap has no text on main, at an open head or as a design in the board checkout | not checked | ids as the review of its design on the board names them |
| 2.13 | SimultaneousArithmeticRealization §4.17 | not found: the roadmap has no text on main, at an open head or as a design in the board checkout | not checked | ids as the review of its design on the board names them |
| 2.13 | ObstructionToMixingPartIII §6.20 | yes (board design) | yes |  |
| 2.13 | ObstructionToMixingPartIII §6.21 | yes (board design) | yes |  |
| 2.13 | HyperfiniteLengthCategories §2.5 | yes (board design) | heading and subject agree; body not compared |  |
| 2.14 | GlobalAndLocalRegisters §1.1 | yes (open head) | heading and subject agree; body not compared |  |
| 2.14 | GlobalAndLocalRegisters §1.2 | yes (open head) | yes |  |
| 2.14 | GlobalAndLocalRegisters §1.3 | yes (open head) | yes |  |
| 2.14 | GlobalAndLocalRegisters §1.4 | yes (open head) | yes |  |
| 2.14 | PressureLawsAndTaggedPackets §1.1 | yes (open head) | heading and subject agree; body not compared |  |
| 2.14 | PressureLawsAndTaggedPackets §1.4 | yes (open head) | yes |  |
| 2.14 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes |  |
| 2.14 | SimultaneousArithmeticRealization §3.12 | not found: the roadmap has no text on main, at an open head or as a design in the board checkout | not checked | ids as the review of its design on the board names them |
| 2.14 | SimultaneousArithmeticRealization §3.15 | not found: the roadmap has no text on main, at an open head or as a design in the board checkout | not checked | ids as the review of its design on the board names them |
| 2.15 | GlobalAndLocalRegisters §5.15 | yes (open head) | yes |  |
| 2.15 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes |  |
| 2.15 | HyperfiniteLengthCategoriesPartII §1.2 | yes (board design) | yes |  |
| 2.15 | HyperfiniteLengthCategoriesPartII §5.14 | yes (board design) | yes |  |
| 2.15 | HyperfiniteLengthCategoriesPartV §1.1 | yes (board design) | yes |  |
| 2.15 | HyperfiniteLengthCategoriesPartV §1.2 | yes (board design) | yes |  |
| 3.16 | RestrictionSpacesOfStationsPartII §1.3 | yes (open head) | yes |  |
| 3.17 | SimultaneousArithmeticRealization §3.12 | not found: the roadmap has no text on main, at an open head or as a design in the board checkout | not checked | ids as the review of its design on the board names them |
| 3.18 | RestrictionSpacesOfStations §1.2 | yes (open head) | yes |  |
| 3.18 | SimultaneousArithmeticRealization §3.12 | not found: the roadmap has no text on main, at an open head or as a design in the board checkout | not checked | ids as the review of its design on the board names them |
| 3.19 | RestrictionSpacesOfStations §1.1 | yes (open head) | yes |  |
| 3.19 | RestrictionSpacesOfStations §1.2 | yes (open head) | yes |  |
| 3.19 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes |  |
| 3.19 | DiophantineApproximationAndTranscendence §0.3 | yes (main) | yes |  |
| 3.19 | HyperfiniteLengthCategories §2.5 | yes (board design) | heading and subject agree; body not compared |  |
| 4.20 | PressureLawsAndTaggedPackets §1.9 | yes (open head) | yes |  |
| 4.20 | PressureLawsAndTaggedPackets §2.3 | yes (open head) | yes |  |
| 4.20 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes |  |
| 4.20 | SimultaneousArithmeticRealization §3.12 | not found: the roadmap has no text on main, at an open head or as a design in the board checkout | not checked | ids as the review of its design on the board names them |
| 4.20 | SimultaneousArithmeticRealization §3.15 | not found: the roadmap has no text on main, at an open head or as a design in the board checkout | not checked | ids as the review of its design on the board names them |
| 4.20 | InterpolationAtRetainedPlaces §1.1 | yes (board design) | heading and subject agree; body not compared |  |
| 4.20 | InterpolationAtRetainedPlaces §1.3 | yes (board design) | yes |  |
| 4.20 | InterpolationAtRetainedPlaces §2.6 | yes (board design) | yes |  |
| 4.20 | InterpolationAtRetainedPlaces §2.10 | yes (board design) | yes |  |
| 4.21 | PressureLawsAndTaggedPackets §2.3 | yes (open head) | yes |  |
| 4.21 | PressureLawsAndTaggedPackets §2.12 | yes (open head) | yes |  |
| 4.21 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes |  |
| 4.21 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes (open head) | yes |  |
| 4.21 | InterpolationAtRetainedPlaces §1.3 | yes (board design) | yes |  |
| 4.21 | InterpolationAtRetainedPlaces §3.12 | yes (board design) | yes |  |
| 4.21 | InterpolationAtRetainedPlaces §3.13 | yes (board design) | yes |  |
| 4.22 | RestrictionSpacesOfStations §1.1 | yes (open head) | yes |  |
| 4.22 | RestrictionSpacesOfStations §1.4 | yes (open head) | heading and subject agree; body not compared |  |
| 4.22 | RestrictionSpacesOfStationsPartII §1.3 | yes (open head) | yes |  |
| 4.23 | PressureLawsAndTaggedPackets §2.3 | yes (open head) | yes |  |
| 4.23 | PressureLawsAndTaggedPackets §2.12 | yes (open head) | yes |  |
| 4.23 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes |  |
| 4.23 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes (open head) | yes |  |
| 4.23 | InterpolationAtRetainedPlaces §1.3 | yes (board design) | yes |  |
| 4.23 | InterpolationAtRetainedPlaces §2.7 | yes (board design) | yes |  |
| 4.23 | InterpolationAtRetainedPlaces §3.12 | yes (board design) | yes |  |
| 4.23 | InterpolationAtRetainedPlaces §3.13 | yes (board design) | yes |  |
| 4.24 | PressureLawsAndTaggedPackets §1.7 | yes (open head) | yes |  |
| 4.24 | PressureLawsAndTaggedPackets §2.3 | yes (open head) | yes |  |
| 4.24 | PressureLawsAndTaggedPackets §2.12 | yes (open head) | yes |  |
| 4.24 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes |  |
| 4.24 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes (open head) | yes |  |
| 4.24 | InterpolationAtRetainedPlaces §1.3 | yes (board design) | yes |  |
| 4.24 | InterpolationAtRetainedPlaces §2.6 | yes (board design) | yes |  |
| 4.24 | InterpolationAtRetainedPlaces §2.7 | yes (board design) | yes |  |
| 4.24 | InterpolationAtRetainedPlaces §2.11 | yes (board design) | yes |  |
| 4.24 | InterpolationAtRetainedPlaces §3.12 | yes (board design) | yes |  |
| 4.24 | InterpolationAtRetainedPlaces §3.13 | yes (board design) | yes |  |
| 4.25 | PressureLawsAndTaggedPackets §1.7 | yes (open head) | yes |  |
| 4.25 | PressureLawsAndTaggedPackets §2.3 | yes (open head) | yes |  |
| 4.25 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes |  |
| 4.25 | InterpolationAtRetainedPlaces §2.6 | yes (board design) | yes |  |
| 4.25 | InterpolationAtRetainedPlaces §2.11 | yes (board design) | yes |  |
| 4.25 | InterpolationAtRetainedPlaces §3.13 | yes (board design) | yes |  |
| 4.25 | InterpolationAtRetainedPlaces §5.19 | yes (board design) | yes |  |
| 4.26 | PressureLawsAndTaggedPackets §2.3 | yes (open head) | yes |  |
| 4.26 | PressureLawsAndTaggedPackets §2.6 | yes (open head) | heading and subject agree; body not compared |  |
| 4.26 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes |  |
| 4.26 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes (open head) | yes |  |
| 4.26 | InterpolationAtRetainedPlaces §1.3 | yes (board design) | yes |  |
| 4.26 | InterpolationAtRetainedPlaces §2.6 | yes (board design) | yes |  |
| 4.26 | InterpolationAtRetainedPlaces §2.9 | yes (board design) | yes |  |
| 4.26 | InterpolationAtRetainedPlaces §2.10 | yes (board design) | yes |  |
| 4.27 | PressureLawsAndTaggedPackets §2.3 | yes (open head) | yes |  |
| 4.27 | PressureLawsAndTaggedPackets §2.6 | yes (open head) | heading and subject agree; body not compared |  |
| 4.27 | PressureLawsAndTaggedPackets §2.12 | yes (open head) | yes |  |
| 4.27 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes |  |
| 4.27 | InterpolationAtRetainedPlaces §3.12 | yes (board design) | yes |  |
| 4.27 | InterpolationAtRetainedPlaces §3.13 | yes (board design) | yes |  |
| 4.27 | InterpolationAtRetainedPlaces §5.19 | yes (board design) | yes |  |
| 5.28 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes |  |
| 5.28 | SimultaneousArithmeticRealization §4.17 | not found: the roadmap has no text on main, at an open head or as a design in the board checkout | not checked | ids as the review of its design on the board names them |
| 5.28 | HyperfiniteLengthCategoriesPartII §5.14 | yes (board design) | yes |  |
| 5.29 | RestrictionSpacesOfStations §1.6 | yes (open head) | yes |  |
| 5.29 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes |  |
| 5.29 | HyperfiniteLengthCategoriesPartII §5.14 | yes (board design) | yes |  |
| 5.30 | RestrictionSpacesOfStations §1.5 | yes (open head) | yes |  |
| 5.30 | RestrictionSpacesOfStations §1.6 | yes (open head) | yes |  |
| 5.30 | RestrictionSpacesOfStationsPartII §1.1 | yes (open head) | yes |  |
| 5.30 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes |  |
| 5.30 | RestrictionSpacesOfStationsPartII §1.3 | yes (open head) | yes |  |
| 5.30 | PressureLawsAndTaggedPackets §2.12 | yes (open head) | yes |  |
| 5.30 | HyperfiniteLengthCategoriesPartII §1.2 | yes (board design) | yes |  |
| 5.30 | HyperfiniteLengthCategoriesPartII §5.14 | yes (board design) | yes |  |
| 5.30 | InterpolationAtRetainedPlaces §2.9 | yes (board design) | yes |  |
| 5.30 | InterpolationAtRetainedPlaces §3.12 | yes (board design) | yes |  |
| 5.30 | InterpolationAtRetainedPlaces §3.13 | yes (board design) | yes |  |
| 5.31 | PressureLawsAndTaggedPackets §2.5 | yes (open head) | yes |  |
| 5.31 | PressureLawsAndTaggedPackets §2.6 | yes (open head) | heading and subject agree; body not compared |  |
| 5.31 | PressureLawsAndTaggedPackets §2.12 | yes (open head) | yes |  |
| 5.31 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes |  |
| 5.31 | SimultaneousArithmeticRealization §4.17 | not found: the roadmap has no text on main, at an open head or as a design in the board checkout | not checked | ids as the review of its design on the board names them |
| 5.32 | RestrictionSpacesOfStations §1.7 | yes (open head) | yes |  |
| 5.32 | PressureLawsAndTaggedPackets §2.5 | yes (open head) | yes |  |
| 5.32 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes |  |
| 5.32 | RestrictionSpacesOfStationsPartIII §1.2 | yes (open head) | yes |  |
| 5.32 | RestrictionSpacesOfStationsPartIII §1.6 | yes (open head) | yes |  |
| 5.32 | RestrictionSpacesOfStationsPartV §1.5 | yes (open head) | yes |  |
| 5.32 | RestrictionSpacesOfStationsPartV §3.10 | yes (open head) | heading and subject agree; body not compared |  |
| 5.32 | RestrictionSpacesOfStationsPartV §3.11 | yes (open head) | heading and subject agree; body not compared |  |
| 5.32 | RestrictionSpacesOfStationsPartV §3.12 | yes (open head) | heading and subject agree; body not compared |  |
| 5.32 | RestrictionSpacesOfStationsPartV §3.13 | yes (open head) | heading and subject agree; body not compared |  |
| 5.32 | RestrictionSpacesOfStationsPartV §3.14 | yes (open head) | yes |  |
| 5.32 | RestrictionSpacesOfStationsPartII §1.1 | yes (open head) | yes |  |
| 5.32 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes |  |
| 5.32 | RestrictionSpacesOfStationsPartII §3.13 | yes (open head) | yes |  |
| 5.32 | InterpolationAtRetainedPlaces §5.19 | yes (board design) | yes |  |
| 5.33 | RestrictionSpacesOfStations §1.2 | yes (open head) | yes |  |
| 5.33 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes |  |
| 5.33 | RestrictionSpacesOfStationsPartII §1.1 | yes (open head) | yes |  |
| 5.33 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes |  |
| 5.33 | RestrictionSpacesOfStationsPartII §5.19 | yes (open head) | heading and subject agree; body not compared |  |
| 5.33 | RestrictionSpacesOfStationsPartIII §2.9 | yes (open head) | yes |  |
| 5.34 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes |  |
| 5.34 | SimultaneousArithmeticRealization §3.15 | not found: the roadmap has no text on main, at an open head or as a design in the board checkout | not checked | ids as the review of its design on the board names them |
| 5.34 | HyperfiniteLengthCategories §4.9 | yes (board design) | heading and subject agree; body not compared |  |
| 5.34 | HyperfiniteLengthCategories §4.10 | yes (board design) | heading and subject agree; body not compared |  |
| 5.34 | HyperfiniteLengthCategories §4.11 | yes (board design) | heading and subject agree; body not compared |  |
| 5.34 | HyperfiniteLengthCategoriesPartII §1.2 | yes (board design) | yes |  |
| 5.34 | HyperfiniteLengthCategoriesPartII §5.14 | yes (board design) | yes |  |
| 5.36 | PressureLawsAndTaggedPackets §2.5 | yes (open head) | yes |  |
| 5.36 | SimultaneousArithmeticRealization §4.17 | not found: the roadmap has no text on main, at an open head or as a design in the board checkout | not checked | ids as the review of its design on the board names them |

## Source issues

- none

## For the human reviewers

- Dependency: SimultaneousArithmeticRealization, cited in 15 sections for the objects of the headline 2.13, is not on main, not an open pull request and not in the merge order; its design on the board has two reviews asking for changes.
- Licence: `commonPrice`, `rowHt` and the finiteness 3.19(a) carry the names the README's locators give for openai/math, lean/OAI/NumberTheory (RankCircuits/Square, EllipticRank/Ambient/Menu/Baskets.lean; Apache-2.0 by `sources.toml`); those files were not read, so binder-level agreement was not compared.
- Not tested: the contents of OAI26lib, the source with 37 of 53 locators, could not be read beyond one file; by the README's locators its sections correspond to files of that library and Layers 3–5 to three of its folders, as the filed text arranges them.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "d985b2ec4dc068d12388ed4349a84560b3b5e5d2", "job": "RT-InterpolationAtRetainedPlacesPartII~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x68"} -->
