<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45094#issuecomment-8074418482 -->
Review (claude) of d58d6e2

Verdict: needs_changes

**Source independence:** 18 passages compared with 3 sources, none copied (longest shared run 11 words, N02); largest share OAI26lib, 20 of 43 locator lines; the library is a tree of files with no table of contents, so contents were compared with OAI26TSF §16.1 (16.1.1–16.1.8): independent.

**Research link:** The pages are the formal form of the restriction hypotheses of OpenAI (2026), *Finiteness of Tate–Shafarevich groups…*, §16.1, and *On the Birch and Swinnerton-Dyer Conjecture…*, §3.4.1, used there toward finiteness of Ш and rank equals order of vanishing; rests on the README's Summary and on both texts.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: every statement is from openai/math, lean/OAI, and its two unrefereed preprints (OpenAI Math Release, 2026, read from the PDFs). Field: mathematics (number theory), passed on its own.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The contracts from RestrictionSpacesOfStations restate §1.1(a) without `r ≥ 0` and §2.9(a) without the equal lengths, and both sentences are false as written

   A reader who takes the supplier contracts as the list of what may be assumed gets two false facts. Under "From TauCetiRoadmap.RestrictionSpacesOfStations" (line 707) the text says that "rowHt(A) ≤ r exactly when every row of every σ(A) has ℓ¹ norm at most e^r". For A = 0 and r = −1 every row has norm 0 ≤ e^(−1), while rowHt(0) = log⁺ 0 = 0 > −1. The supplier's design states the equivalence with "r ≥ 0 and" (its 1.1(a)). The same paragraph gives "U ⊓ Im_t = ρ_t(U) for U free in X free". For X = ℤ/p² with ρ_t = p^t, U = pX (free of length 1 and mass 1) and t = 1: U ⊓ Im_1(X) = pX, while ρ_1(U) = p²X = 0. The supplier's 2.9(a) asks U free (B, m) in X free (B, k), the same length.

   No route here is affected: 1.3 uses the direction with r = rowHt(A) ≥ 0, and 5.20(c) applies 2.9(a) to U and X of the same length B′. The smallest change: write "rowHt(A) ≤ r exactly when r ≥ 0 and every row …", and "U ⊓ Im_t = ρ_t(U) for U free of length B in X free of length B". With these, the instance A = 0, r = −1 gives "false exactly when false", and U = pX in ℤ/p² is excluded.

2. **F02** (P2) The sentence closing 3.11 says that clause (18) has no hypothesis on s, while the clause is stated for slots that are not live

   The hot page is one of the nine pages of the headline, and its closing sentence (line 374) tells an implementer which hypotheses each field carries. Clause (18) reads "For s not live, every p and every m: Y(s, p, m) = Vy(μ_s, p)" (line 367), and the library's field `Y_off` has the hypothesis `¬ z.Live s` (OAI26lib, Rect/HotPage.lean, in the class `HotPage`). The closing sentence says "Clause (18) has no hypothesis on s, p and m". The two readings give different pages: a printing with Y(s, p, sep) ≠ Vy(μ_s, p) for one live s satisfies (18) as numbered and fails it as the closing sentence describes.

   The filed text (§11, board issue 41561) has "Clause (18) has no hypothesis on p and m"; the design added s. The smallest change is to restore that wording: "Clause (18) asks only that s is not live, with no hypothesis on p and m". The section header "each for live s" then reads correctly with (18) as its one exception.

**Summary.** The design carries the twenty filed sections faithfully, and every route, Check and sampled locator I recomputed or opened is sound; changes are needed only for two sentences. One restates two supplier clauses in the supplier contracts without a hypothesis each needs, so that both are false as written, and one sentence of commentary in 3.11 contradicts clause (18) of the hot page and the filed text. There are four small corrections and two format notes, none blocking.

## C01 — The Summary describes a factory without its condition on the rate

The Summary's bullet on factories (line 11) says "a factory, a plain trial with unit 1 that also satisfies the price page". By 3.16(a) a factory also has val(rate) ≺_v(h) 1 (the library's `Factory.discount`). The stated conclusions hold without it, so nothing is false, but the apposition reads as the definition. Add "and whose rebate rate is tiny at h", or drop the apposition.

## C02 — Clause 3.11(22) does not say that e is an internal integer

Clauses (19) and (20) say e ∈ ℕˢ; (22) names no type for e, and the first Check of 3.12 applies it at e = −j. The library's `cost_twist_mass` takes e : ℤˢ (the argument of `Mode.twist`). Write "e ∈ ℤˢ with load(e) moderate at d" in (22), so that the Check of 3.12 is visibly an instance.

## C03 — Four Needs lines omit sections of Layer 1 that their statements use

3.13 (valid modes, sep, canon in MaskPage and escape), 3.14 (canon in clauses (12) and (13)), 5.19 (valid modes and canon in AirPage (3)–(7)) and 4.18 (sep, canon, and live slots of 1.1) use 1.6, respectively 1.1, without listing them. Each lists 2.7, which needs both, so no schedule is wrong; the lines are only incomplete for a reader who takes them item by item. Add 1.6 to the four lines and 1.1 to that of 4.18, and to the Dependencies paragraphs.

## C04 — The general comparison of coordinates with conjugates is now stated in RestrictionSpacesOfStations §1.21, not §1.4(b)

The Classification of 1.3 and "Compared only" in Scope and ownership cite RestrictionSpacesOfStations §1.4(b) for the comparison for every ℚ-basis. In that roadmap's design as it stands now (board commit 0f1cd90f0), 1.4(b) only recalls the statement, which is its section 1.21, and the row-sum size N(A) is its 1.20 (recalled by 1.1(c)). Cite §1.21 (and §1.20 for N), and add 1.20–1.21 to the list of that roadmap's sections in the Conventions ("has 1.1–1.7, 2.8–2.10, …"). These are comparisons, on no Needs line.

## N01 — For the package stage: the equivalence in 4.18(d) is Mathlib's `Subring.mem_closure`

The first sentence of 4.18(d) holds by that one lemma. In `Suggested.lean` define tensor lifts through `Subring.closure` and state the consequences with content (|v(f(σ))| ≤ 1 for every tensor lift; tensor units closed under products), not the equivalence.

## N02 — One phrase of the Comparison of 3.11 follows the manuscript for eleven words

"between the translates by the extrema of z/s, with slack tℓ/a" is OAI26TSF Definition 16.9 (OAI26TSF line 22013) word for word. It is a technical phrase below the length that counts as copying; rewording it ("bounded on both sides by translates at the least and the greatest value of z/s, up to tℓ/a") would remove the question.

## Adversarial table

Values computed by me; "lib" is OAI26lib at commit 25d68c0, read in the sources cache.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(b) scale relations | each mid; roomy true, false | slotCap = v(mid(u, mid(u, basic))) < v(mid(u, basic)) = floorWide < v(basic) ≤ v(d); 1 ≺ at each step by HLC II §1.4(b); loft = v(mid(basic, bigger)) moderate at bigger, not at basic | holds; loft a width iff roomy | none |
| 1.1(c) live slots | band (1, 2), t = 1; t = 2·slotCap; a, 1/a, t ≤ v(u)^k | b = 2 < slotCap; 2·slotCap > slotCap; b ≤ 2v(u)^k ≤ v(u)^(k+1) < slotCap; μ ≤ t·log 2 ≤ slotCap < floorWide | holds; matches lib Guards (`Live`, `Live.mu`, `Live.lt`) | none |
| 1.2(c) price ≤ ht needs OK | scalar(1/2) | rowHt = log⁺(1/2) = 0; any clearing b = 2c with c a nonzero integer, house ≥ 2, logHouse ≥ log 2; b = 2 clears at log 2; price = log 2/n > 0 = ht | Check true | none |
| 1.2(c) price(scalar c⁻¹) | integral c ≠ 0 | c clears c⁻¹·1: c·c⁻¹·1 = 1, rowHt(1) = 0 ≤ logHouse(c) | ≤ home(c)/n | none |
| 1.2(d) step | x = log p/(2n); x = −1; x = 0 | ⌈1/2⌉ = 1, fare = log p/n ∈ [x, x + log p/n]; step 0, fare 0 ≥ −1; step 0, fare 0 | holds; lib `step` uses ⌈·⌉₊ | none |
| 1.2(d) fare(step) ≈ x | p in menu, x ≥ 0 | 0 ≤ fare − x ≤ log p/n; log p ≤ v(u)^k ≤ v(sharp)^k; n > T⁴ > v(sharp)^(4m) for all m | tiny at sharp and G | none |
| 1.3(b) | ℚ(i), kit (1, i), cost 0, x = 1 + i | surcharge = log 2 + 1 = 1.6931; √2 = 1.414 ≤ e^1.6931 = 5.44; coords 1 ≤ e^2.0397 = 7.69; n_K·e^cost·2 = 4 ≤ 2e = 5.44 | holds; from RSS §1.4(a) | none |
| 1.3(a) act | A = (1/2) over ℚ | coeff(1/2) = 0, act(A)x = 0 ≠ x/2 | integrality needed, as stated | none |
| 1.4(c) B > 0, window | bar > v(u)^k ≥ 2; (ℤ/p⁴)^m, B = 2 | res(bar) > 0; film = pV₂ ≅ (ℤ/p³)^m, length 3m = (3B/2)m; Vy = pV₂/p³V₂ ≅ (ℤ/p²)^m, length 2m = Bm | holds | none |
| 1.4(a) track(0), track(−A) | A OK | track 0 = track 0 + track 0; track(−A) + track(A) = track 0 | 0; −track(A); lib Motor has `track_one`, `track_mul`, `track_add` on OK only | none |
| 1.5(b), (c) (used by 1.4, 5.20) | (ℤ/p³)², (1, 2); ℤ/p³, (2, 2); ×p : ℤ/p² → ℤ/p³ | (ℤ/p²)², length 4 = 2·2; ℤ/p, length 1 ≠ 2; mod p, 1 ↦ p ≡ 0 | holds; both hypotheses needed | none |
| 1.6(c) notch | n = 4, t = 1, i = 0, 2, 5 | thickness 1/4, 1/2, 1; orders 1, 2, 4 = min(4, max(i, 1)); ⌈nt⌉ ≤ i forces i ≥ 1 and t ≤ i/n | holds; lib `notch_m`, `notch_full` | none |
| 1.6(b) modes | twist(twist(sep, 3), −3); flag | shift 0, shape 1; flag(ratio twist) = 0, canon 1 | holds; lib `flag` in HotPage.lean | none |
| 3.8 (9 clauses) | each field of lib `SectionPage` against (1)–(9) | hypotheses and conclusions agree field by field; (9): dim unit·(res x + res y) = unit·res w | same | none |
| 3.9 (13 clauses) | lib `ColdPage`; I a point, I empty | agree; rank ev(s, μ_s) = unit·res μ_s = dim X(s); 0 = unit·min(res x, 0) | same | none |
| 3.10 (12 clauses) | lib `FlightPage`; integral permit; ℚ(i), p = 2 | agree; (4): p^(a−c) = p^(b−c)·p^(a−b); (9): p^(−e)·p^e = 1; diff(2) = 2·log 2/2 = log 2, sepBill = 2·ord(s) | page satisfiable | none |
| 3.11 (23 clauses) | lib `HotPage`; twist(canon, e), e ≥ 0 | (1)–(17), (19)–(23) agree; (18) has `¬ Live s`; cost = −unit·res(fare·ν), range dim = B·unit·res μ − unit·res(fare·ν) ∈ [0, B·unit·res μ] since fare·ν ≤ (fare/a)·μ < bar·μ | clauses carried; closing sentence wrong | R02, C02 |
| 3.13 | lib `MaskPage`, `PricePage`, `booked`; A = vert 1; menu {2, 3} | agree; htB(booked) = log(bookingNum)/n; bookingNum = 6^booking, logSize ∈ [floorWide·log 6, floorWide·log 6 + log 6/n) | holds | none |
| 3.14 (13 clauses) | lib `DigitPage`; (6) at b = a, a·p; (11) | agree; masses 0 and unit·res x; unit·res(s.t·log p·ℓ_s/log p) = unit·res μ_s | consistent with 3.8(2), 3.11(1) | none |
| 3.15 (12 clauses) | lib `LensPage`; bands (1, 2), (2, 4), t = 1, p = 2 | agree ((10): `w.I = s.I`); ν_t = 1/4, dim = unit·res(log 2/4) = 0.1733·unit; c₂μ_s = 0 ≤ 0.1733 ≤ (log 2)² = 0.4805 = c₁μ_s; in general by 1 − a/b ≤ ℓ ≤ b/a − 1 | consistent | none |
| 3.16(a) | lib `Pages`, `Trial`, `Factory` | 9 + 13 + 12 + 23 + 14 + 1 + 1 + 13 + 12 = 98; Factory = Trial true + unit = 1 + rate + PricePage | as stated | C01 (Summary) |
| 3.16 Check, unit = 0 model | each page on zero objects | dims 0 = 0·(…); zero family radial (0 = id); ht(⊥) = 0; red(⊥) = ⊥; (3.12(7)) 0 = 0 + 0 − 0 | all 98 clauses hold | none |
| 3.16(b) | unit = 1, den = ⊥ | dim X(s) = res μ_s; V₂ free (2B, res x), Vy free (B, res x) | holds; lib `dim_X`, `free_V₂`, `free_Vy` | none |
| 4.17(a)–(c) | i = 0; i ≥ ord(s) | Y(notch(s, 0)) has dimension B·unit·0 = 0, tail = Y; notch = s, resY = id, tail = ⊥ | holds; lib Tail.lean | none |
| 4.18(a), (d) (headline hypothesis) | constants 1, p, 1/p; first and second differences | norms 1, 1/p, p; [[ξ − 1, 0], [0, 0]], x − 1 ∉ (x − 1)² in ℤ[x, x⁻¹]; ξ² − 2ξ + 1 = (ξ − 1)² | holds; lib `TensorLift`, `UniversalOrder` | N01 |
| 4.18(c) (headline hypothesis) | lib `Gauges` | ∃U ∀A, A′, h, i; U fixes range changeY(canon, sep); `sep_surj` | as stated | none |
| 5.19(c) AirPage (headline hypothesis) | lib `PlusPage`, `Extra`, `onDouble`, `onMiddle`; slot (1/bar, 2/bar), t = 1 | (a), (b) agree; 1/a = bar ≤ bar², b = 2/bar ≤ 1, bar > slotCap | plus, not live | C03 |
| 5.20(b), (c) | ℤ/p⁴, B = 2; ℤ/p³, B = 1; ℤ/p², B = 2, S = 0 | drip ≅ ℤ/p² free (2, 1); drip ≅ ℤ/p free (1, 1); wrap with drip 0, not free (2, 1) | holds; 2B ≤ B′ needed; route: dim π(ρ_t D) = (dim D − tm) − (dim D − Bm) = (B − t)m | none |
| Contract of RSS §1.1(a) | A = 0, r = −1 | rows 0 ≤ e^(−1); rowHt(0) = 0 > −1 | false as written | R01 |
| Contract of RSS §2.9(a) | U = pX in X = ℤ/p², t = 1 | U ⊓ Im_1 = pX; ρ_1(U) = 0 | false without equal lengths | R01 |

## Verified sound

- **Principles.** No route-specific shortcut, no algorithm, no copied passage, no `Suggested.lean` at this stage. The plan has `"gaps": []` and no `gap:` prerequisite; the README has no "must provide" line.
- **Sample.** All fifteen sampled sections (1.1, 1.2, 1.3, 1.4, 1.6, 3.8, 3.9, 3.10, 3.11, 3.13, 3.14, 3.15, 3.16, 4.17, 5.20) were compared with the library files their Locators name (Guards, Manifest, Tariff, Fare, Lanes, Handling, Boot, Sheets, Film, Mode, SlotOrder, Notch, SectionPage, ColdPage, FlightPage, HotPage, MaskPage, DigitPage, LensPage, Pages, Tail, Mount, Budget, Raw), and beyond the sample 4.18 (TensorLift, Gauges) and 5.19 (Raw). Every declaration named exists there; 31 files hold no `sorry`, `axiom` or `native_decide`. The author flagged no locator as unverified.
- **Manuscript locators.** OAI26TSF: §16.1 p. 436; Definition 16.1 p. 437; Definition 16.2 pp. 437–438; §16.1.3 and Definition 16.3 p. 438; Definitions 16.4, 16.6, Example 16.7 p. 439; §16.1.5, Definition 16.8, §16.1.6 p. 440; Definition 16.9, Theorem 16.10 p. 441 (printed numbers read from the running heads). OAI26BSD: §3.4.1 p. 50; Definition 3.30 p. 51; 3.31–3.33 p. 52; Theorem 3.34 p. 53; Definition 3.35 p. 54; §3.4.4 p. 58; Definition 3.81 p. 104; Definition 4.13 p. 122 (bridge depth (t − w)·log p/(Pb)); Theorem 4.14 p. 123 (high lens of thickness w + t/P). Each comparison sentence of the sampled sections is supported at its locator.
- **Mathlib at the pin.** `Subring.closure`, `Subring.mem_closure` (Algebra/Ring/Subring/Basic.lean), `Subring.one_mem`, `zero_mem`, `mul_mem`, `add_mem`, `neg_mem` (Algebra/Ring/Subring/Defs.lean), `Subring.prod_mem`, `PadicComplex`, `PadicComplex.isNonarchimedean` (NumberTheory/Padics/Complex.lean), `Nat.le_ceil`, `Nat.ceil_mono`, `Nat.ceil_natCast`, `Nat.ceil_lt_add_one` (Algebra/Order/Floor/Semiring.lean), `Matrix.diagonal`, `Int.castRingHom`: all found.
- **Supplier citations.** Resolved against the suppliers' designs on the board as they stand now (RestrictionSpacesOfStations at 0f1cd90f0, HyperfiniteLengthCategories at b8bf133f1, PartII at c84f4ebbe, PartIII at 67ae22b9c) and PressureLawsAndTaggedPacketsPartIII at its open head. Every cited section exists and states what is used: RestrictionSpacesOfStations §§1.1, 1.2, 1.4(a), 1.5(b), 1.6(b), 1.7(c)–(d), 2.8(c)–(e), 2.9(a), (d), 2.10(d), (f), 3.11, 5.17, 5.18(a), 5.19(a); HyperfiniteLengthCategories §§2.4, 2.5, 3.6, 3.7, 4.9; PartII §§1.1, 1.2, 1.4(b), 2.6, 2.7(d), 4.12(b); PartIII §§1.2, 2.4, 2.6, 3.9(c)–(d), 3.10(a), 3.12, 3.13, 3.14(a), 4.15(c); PressureLawsAndTaggedPacketsPartIII Conventions, §§3.6(a), 3.7, 3.8. LinearFormsInLogarithms §3.2 exists on main and is on no Needs line.
- **Dependency check.** Output: `candidate: RestrictionSpacesOfStationsPartII is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIII (the intake inserts it when its design is accepted)`; `depcheck: 137 roadmaps, 668 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- **Section check.** Every line I read of its output (the last 59) is `UNRESOLVED: … no roadmap has that name`, for RestrictionSpacesOfStations and HyperfiniteLengthCategories, PartII and PartIII, which are board designs and not yet in the tree; I saw no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. Citations of PressureLawsAndTaggedPacketsPartIII were read at its open head and gave no line.
- **Organisation.** The order of the layers is forced: 2.7 needs 1.1, 1.2, 1.4, 1.6; every page needs 2.7; 4.17 needs 3.11; 5.19 needs 3.12 and 3.13; 5.20 needs 3.12. No layer is named after a source's chapter.
- **Duplication.** No roadmap on main or open, and no pinned library, states plates, pages, tensor lifts, crops or wraps; the Mathlib notions used (subring closure, ℂ_p, ceiling) are cited, not restated.

Overlap check: read SimultaneousArithmeticRealizationPartIII, SimultaneousArithmeticRealizationPartII, ActivationOfProjectedProductsPartV; nothing shared (their stations, kits and motors are those of PressureLawsAndTaggedPacketsPartIV and PartV, which the Conventions already set apart).

Downstream use: the family headline (RestrictionSpacesOfStationsPartVI: every fair boat has a printing whose hoisted plates satisfy the pages and the gauge law and carry an air with the air page), 7 clauses: plates → 2.7(b); Pages → 3.16(a) with 3.8–3.15; gauge law → 4.18(c) with 4.17 and 4.18(a)–(b); air and air page → 5.19(c) with 5.19(a)–(b), 3.12, 3.13; plain sheets → 1.4(b); fair boats and hoisting → RestrictionSpacesOfStationsPartVI; prism statement → PressureLawsAndTaggedPacketsPartIII §3.7.

Downstream use: factories (3.16(b)), 5 clauses: plain trial → 3.16(a); unit = 1 → 1.4(a); rate → 1.4(a) with RestrictionSpacesOfStations §5.17(b); price page → 3.13(c); free windows → 1.4(c) with 1.5(b).

Filed text: 20 sections compared; departures: R02.

Beyond the filed text the design adds 4.18(d), 5.20(c), the Checks, and the lettering of 2.7 and 3.13; each was verified above. The filed citation of LinearFormsInLogarithms §3.2 "with the additions of Part I" follows those additions to RestrictionSpacesOfStations §§1.20–1.21, where the board placed them (see C04).

Source independence: 18 passages compared with 3 sources, none copied (longest shared run 11 words, N02); largest share OAI26lib, 20 of 43 locator lines; the library is a tree of files with no table of contents, so contents were compared with OAI26TSF §16.1 (16.1.1–16.1.8): independent.

Research link: The pages are the formal form of the restriction hypotheses of OpenAI (2026), *Finiteness of Tate–Shafarevich groups…*, §16.1, and *On the Birch and Swinnerton-Dyer Conjecture…*, §3.4.1, used there toward finiteness of Ш and rank equals order of vanishing; rests on the README's Summary and on both texts.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: every statement is from openai/math, lean/OAI, and its two unrefereed preprints (OpenAI Math Release, 2026, read from the PDFs). Field: mathematics (number theory), passed on its own.

## Not verifiable

- Elaboration: not available in this lane, and a design has no `Suggested.lean`; nothing was elaborated.
- The four family suppliers are designs on the board, each repaired after a review that asked for changes and none yet accepted. I resolved the citations at the commits named above; a later repair of a supplier can move a clause.
- 3.12 (TrayPage.lean), 2.7 (Plates.lean, Symbols.lean), 1.5 (Crop.lean) and Track.lean were not compared field by field with the library; they are outside the sample. Their statements were checked against the filed text and by the computations above.
- Ownership against the open pull requests was checked through the closest-roadmap lists and three roadmaps read; a search by object over all open heads returned nothing usable.

## Source issues

- none

## For the human reviewers

- Merge order: the roadmap cites RestrictionSpacesOfStations and HyperfiniteLengthCategories, PartII, PartIII, which are board designs only (not on main, no pull request, not in the merge order); it must be placed after all four.
- Licence: the README's names of the library's objects (SectionPage, Pages, Gauges, tailY, …) are those of openai/math, lean/OAI (Apache-2.0, files without copyright lines); a `Suggested.lean` written with them will agree with that formalisation in names and statements.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "d58d6e21fbe64f807a1a36d509ed96eb7ee99bd5", "job": "REV-DESIGN-RestrictionSpacesOfStationsPartII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
