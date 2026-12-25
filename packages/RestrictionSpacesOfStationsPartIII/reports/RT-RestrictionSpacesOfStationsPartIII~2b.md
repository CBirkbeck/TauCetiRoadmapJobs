<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45624#issuecomment-8078109996 -->
Red team round 2 pass b (claude) of e4cd8df

Verdict: accepted

**Source independence:** 12 passages compared with 4 sources (OAI26TSF §16.1.3 twice, Definitions 16.9 and 16.12 twice, Theorem 16.13; OAI26BSD Definition 3.31 and the paragraph after it, twice; Mil20 §7 at Theorem 7.58; OAI26lib Rectangle/Scalar.lean; the three docstrings of `Suggested.lean`), none copied; longest shared run 6 words ("when the increase in width covers", README 1.3 against OAI26BSD line 2514), a one-clause rule. Largest share OAI26lib, 14 of 24 locators counted by section (OAI26TSF 7, OAI26BSD 2, Mil20 1). Contents compared with OAI26lib's list of files as the README gives it (the library has no table of contents): Permit.lean is split between 1.2 and 1.6, Contract.lean between 2.12 and 2.13, 1.3 joins Routing and Slice, 2.9 joins Offer and part of Budget; the order is the one the needs force (1.2 before 1.6, 1.3 and 1.4 before 1.5, 2.8 before 2.9, 2.7 before 2.10, 2.7–2.12 before 2.13): independent. Only one of the library's 21 files was opened in this pass (see the human reviewers' section).

**Research link:** Layers 1 and 2 are the station-plate calculus and rebasing contracts behind §16.1 of OpenAI (2026), *Finiteness of Tate–Shafarevich groups*, and §3.4.1 of OpenAI (2026), *On the Birch and Swinnerton-Dyer Conjecture*, both unrefereed; Layer 0 is classical ramification theory (Milne 2020, Theorems 3.35 and 7.58). Rests on the README and the three texts as opened.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance for OAI26lib (openai/math at 25d68c0), which carries every headline target and central notion, 0.14 included. Field: algebraic number theory and a nonstandard linear calculus, passes. No cited author matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Source independence: 12 passages compared with 4 sources (OAI26TSF §16.1.3 twice, Definitions 16.9 and 16.12 twice, Theorem 16.13; OAI26BSD Definition 3.31 and the paragraph after it, twice; Mil20 §7 at Theorem 7.58; OAI26lib Rectangle/Scalar.lean; the three docstrings of `Suggested.lean`), none copied; longest shared run 6 words ("when the increase in width covers", README 1.3 against OAI26BSD line 2514), a one-clause rule. Largest share OAI26lib, 14 of 24 locators counted by section (OAI26TSF 7, OAI26BSD 2, Mil20 1). Contents compared with OAI26lib's list of files as the README gives it (the library has no table of contents): Permit.lean is split between 1.2 and 1.6, Contract.lean between 2.12 and 2.13, 1.3 joins Routing and Slice, 2.9 joins Offer and part of Budget; the order is the one the needs force (1.2 before 1.6, 1.3 and 1.4 before 1.5, 2.8 before 2.9, 2.7 before 2.10, 2.7–2.12 before 2.13): independent. Only one of the library's 21 files was opened in this pass (see the human reviewers' section).

Research link: Layers 1 and 2 are the station-plate calculus and rebasing contracts behind §16.1 of OpenAI (2026), *Finiteness of Tate–Shafarevich groups*, and §3.4.1 of OpenAI (2026), *On the Birch and Swinnerton-Dyer Conjecture*, both unrefereed; Layer 0 is classical ramification theory (Milne 2020, Theorems 3.35 and 7.58). Rests on the README and the three texts as opened.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance for OAI26lib (openai/math at 25d68c0), which carries every headline target and central notion, 0.14 included. Field: algebraic number theory and a nonstandard linear calculus, passes. No cited author matches the pull request's author.

**Summary.** No finding; two format notes, none blocking. Every finding, correction and note of round 1 was checked against this head (next section): all are repaired or settled, and no repair introduced an error. The full pass was run again: the three declarations and all fourteen sections were recomputed, every clause number of the section, cold and flight pages that a route uses was read in the accepted design of RestrictionSpacesOfStationsPartII, and the pinned declarations were opened.

## Round 1, finding by finding

**Pass b, F01 (P1), the two family roadmaps had no text: settled, the dispute holds.** The repair changed nothing and says that both roadmaps now have accepted designs. I confirmed it on the board's main branch (commit 1629280): `packages/RestrictionSpacesOfStations/design/README.md`, `packages/RestrictionSpacesOfStationsPartII/design/README.md` and the three of `packages/HyperfiniteLengthCategories*/design/README.md` exist, each with a `design/review.json` of status `accepted`, and `merge-order/ORDER.txt` there has HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartIII at lines 526, 528 and 529, RestrictionSpacesOfStations at 621, RestrictionSpacesOfStationsPartII at 623 and this roadmap at 624. The branch under review predates those commits (its own `merge-order/ORDER.txt` has this roadmap at line 548 and none of the five), which is why round 1 found nothing. Every cited id exists in those designs with the content used (table of supplier citations below). What remains is under `## Not verifiable`: the ids are those of designs, not yet of packages.

**Pass b, F02 (P2), and pass a, C01, needs lines without the family's sections: settled as not actionable in this package.** The reason given is that the section check reads the content repository and its open pull requests, where the five roadmaps do not exist, so a needs line naming them is refused. I did not repeat the probe; the reason is consistent with what the section check prints at this head (it reads PressureLawsAndTaggedPacketsPartIII from its open pull request and reports nothing else), and I do not hold the finding against it. The citations stand, signed and section by section, in the two `### Dependencies` paragraphs (lines 325 and 547); I checked each route's citations against those lists and found none missing.

**Pass a, C02, and pass b, C01, `log_rootDiscr_eq_sum` is one library lemma: repaired.** `Suggested.lean` now has one definition and two theorems; the Formal-statements bullet reads "The laws of 0.14(b) follow from the factorisation of |disc K| in a few lines and are stated in the README only", and the route of 0.14(b) names Mathlib `Real.log_nat_eq_sum_factorization` (it exists, in Mathlib/Analysis/SpecialFunctions/Log/Basic.lean). The README names no Lean declaration that the file lacks.

**Pass b, C02, the locator of the integral action: repaired.** 1.3 reads "OAI26BSD, in the paragraph after Definition 3.31 (p. 52)", and 1.5 "Definition 3.31 and the paragraph after it (p. 52)"; the definition is at OAI26BSD line 2509 and the sentences used at lines 2512–2515, on printed page 52.

**Pass b, C03, `placeAPI` is a theorem: repaired.** 0.14 reads "the field unram_iff of the library's Prop-valued class PlaceAPI, which the library's theorem placeAPI proves"; 1.2 reads "the theorem placeAPI supplying that argument".

**Pass a, N01, uncited locators in the References: repaired.** The entry reads "Cited: §16.1.3 (p. 438), Definition 16.9 (p. 441), Definition 16.12 and Theorem 16.13 (p. 443), all in §16.1 (from p. 436), and §16.4 (from p. 451)"; §16.4 is cited in the Scope, and it begins on printed page 451 (OAI26TSF line 22502).

**Pass a, N02, two Checks use sections outside the needs lines: repaired.** The Dependencies of Layer 2 read "No statement of Layer 2 uses a section of Layers 0 and 1" and name the two Checks (2.7 with 1.3(c), 2.11 with 2.13(b)). I looked for a third such Check and found none.

**Pass b, N01, the consumer's id for the inertia criterion: repaired.** The Numbering bullet reads "The inertia criterion at an embedding, on which 1.2(c′) rests, is 0.14(a)(iii); 1.2(c′) itself has no sub-clauses."

**Pass b, N02, the description of Definition 16.12 in 2.10: repaired.** The paragraph now starts from the library's cut and says it "stands for one member of a natural pair of cuts"; the list in the source's order is gone, and the new sentence agrees with the definition (two nested subobjects of every section and slot, each a fixed proportion of the fine length; OAI26TSF lines 22089–22095).

The two questions of round 1 are answered correctly: `AlgEquiv` at the pin asks only for `SMul R A` and `SMul R B` (Mathlib/Algebra/Algebra/Equiv.lean), so `K ≃ₐ[ℚ] K` elaborates under `[Field K]`; and X(s) = V(μ_s) is RestrictionSpacesOfStationsPartII §1.4(b) in its design.

## N01 — "2.11–2.13 use the sections before them" says more than the Dependencies

In "How to read the build" (line 19) the sentence reads as if 2.12 used 2.11 and 2.11–2.12 used 2.8; the needs lines and the Dependencies of Layer 2 give 2.11 and 2.12 the sections 2.7, 2.9 and 2.10 only. "2.11 and 2.12 use 2.7, 2.9 and 2.10, and 2.13 all of 2.7–2.12" would agree with them.

## N02 — The Scope cites HyperfiniteLengthCategories §§4.9–4.11, the contracts and the Dependencies only §4.9

Line 566 against lines 547 and 614. The closure rule the Conventions use is in §4.9(d) of that design, so §4.9 suffices; one of the two lists would be brought to the other.

## Declarations of `Suggested.lean`

| declaration | context (all binders in its own signature; the file has no `variable`) | README | values computed | result |
| --- | --- | --- | --- | --- |
| `IsInertialAt` (def, real body) | `(p) [Fact p.Prime] {K} [Field K] (v : K →+* ℂ_[p]) (σ : K ≃ₐ[ℚ] K)` | 0.14, definition | ℚ(i), p = 2, σ = c: x = a + bi with a, b in ℤ_(2), ‖v(cx) − v(x)‖ = ‖2b‖ ≤ 1/2 < 1, holds. p = 3, x = i: ‖−2i‖ = 1, fails. p = 5, 𝔭_v = (2 + i), x = 2 + i: ‖−2i‖ = 1, fails. σ = 1: 0 < 1 always. Wrong model "σ preserves ‖v·‖" holds for c at p = 3 and is excluded by x = i | the intended object |
| `card_isInertialAt_eq_ramificationIdxIn` | adds `(K) [NumberField K] [IsGalois ℚ K]` | 0.14(a)(ii) | ℚ(i): p = 2 gives 2 = e₂; p = 3 gives 1 = 1; p = 5 gives 1 = 1. K = ℚ: 1 = 1. Cubic of discriminant −23 at 23 (trivial automorphism group, 23 = 𝔭₁𝔭₂²): left side 1, ramification indices 1 and 2, excluded by `IsGalois` | true as typed; README's generality |
| `not_dvd_discr_iff_forall_isInertialAt_eq_one` | same | 0.14(a)(iii) | ℚ(i): p = 2, 2 ∣ −4 and c inertial (both sides false); p = 3 and 5, both true. ℚ: disc 1, both true. Cubic −23 at 23: left false, right true, excluded by `IsGalois` | true as typed |

Neither theorem is one library lemma: each needs 0.14(a)(i), which neither library has (searched for the predicate by object in both pins and in the roadmaps on main and at the open heads: no match). The elaborated types the worker recorded agree with the file. I ran no Lean.

## The adversarial pass

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.14(a)(i), route | x = a/b, b ∉ 𝔭_v, σ in the inertia group | σx − x = ((σa − a)b − a(σb − b))/(b·σb); numerator in 𝔭_v, ‖v(b·σb)‖ = 1 | holds | none |
| 0.14(b) and Checks | ℚ(i); ℚ(√−3); ℚ; s = {3, 5} for ℚ(i) | 2·log 2/2 = 0.693147 = log 4/2; (log 3)/2 = 0.549306; 0 = empty sum; 0 ≠ log 2 | holds; s must contain the primes of the discriminant | none |
| 0.14 Check, cubic | x³ − x − 1 | disc = 4 − 27 = −23 | true | none |
| Conventions, ≲ against ≲_G | x = 1/v(sharp), G < sharp | below v(G)^(−k) for every k; not below v(sharp)^(−1) | tiny at G, not at sharp | none |
| Conventions, twists | powMat(p, −1) from twist(m, 1) to m; from m to m | flight page (9) at twist(m, 1) and −1; flight page (6) at m′ = m would give ‖v(1/p)‖ = p ≤ 1 | first flies, second cannot | none |
| 1.1(a) | x = 1/2, x = 0 | row-sum size 1/2, log⁺ = 0 = home(1/2); scalar(0) = 0, Full asked only for x ≠ 0 | holds | none |
| 1.1(b), (b′), Check | x = 1/2 in ℚ(i); r = price + 1/n | clearers are 2ℤ[i] ∖ 0, house ≥ 2, b = 2 gives log 2 and row height of 1 is 0; strict r > price is what the supplier's clause takes | holds | none |
| 1.2(a) | (w∘σ⁻¹, σ) and (w, σ) | w(σ⁻¹σa) = w(a); IntegralAt at w∘σ is ‖w(σa)‖ ≤ 1 | both directions | none |
| 1.2(c′), Check | ℚ(i), A = 1 at σ = 1, 0 at c | p = 2: A_(v, c) = 0 ≠ 1; p = 5: only g = 1 inertial | incoherent at 2, coherent at 5 | none |
| 1.2(d) | ℚ(i); p outside the discriminant | Σ diff = log 2 = rd; diff(p) = 0 ≤ rd | holds | none |
| 1.3(c) | x ≲_G y with y < x | v(y) ≤ v(x) and dim v(x) ≤ dim v(y), so equal | holds | none |
| 1.3(e) | m = 1; section page (9) at (ℓ, x, ℓ + x) | ℓ = 0, natMat(1) = 1: the last claim of (c); copair at (0, u) | holds | none |
| 1.4 | br(s, 0); b = 2 | br(0) = br(0) + br(0); price(scalar 2) ≤ (log 2)/n | holds | none |
| 1.5(a)–(b) | cold page (7) at A = 1, y = μ_s; (8) at x = μ_s and μ_t | ev(s, μ_s)∘vx(x, μ_s, 1) = ev(s, x); resX(s, t)∘ev(s, μ_t) = id | holds | none |
| 1.5(c), Check | t = s | rank unit·res μ_s against 2·unit·res μ_s for res x ≥ 2·res μ_s | apartness needed and present | none |
| 1.5(e)–(g), Check | res μ_s = res μ_t = 1; res x = 3, 2; unit = 0 | rank 2·unit, dim V = 3·unit, target 2·unit; at 2 all equal; at unit 0 all dimensions 0 | surjective not injective; bijective; consistent | none |
| 1.6(d), Check | n = 10, s.t = 1/4, p = 2, ℚ(i) | ord = 3, ⌈diff/log p⌉ = 1, fares 0.207944 and 0.415888, toll 0.623832 ≤ 0.35·5·log 2 = 1.213008 | holds | none |
| 1.6(d), constants | n·s.t integral | toll = 3·s.t·log 2 > 2·s.t·log 2 and ≤ 5·s.t·log 2 | 2 and 3 needed | none |
| 1.6(e) | X ≤ 0; X > 0 | step 0, fare 0 ≥ X; X ≤ fare ≤ X + log p/n; toll/log p ≤ (s.t + 1)(4·rd + 3) from log p ≥ 1/2 | holds | none |
| 1.6(f) | chain m → m₁ → twist(canon, shift m′) → m′ | flight page (12) twisted by sepBill, (11), (10) with shape m ≤ 2 and shift m₁ ≤ shift m, (10) with shape 0 ≤ shape m′ | composes | none |
| 2.7 Checks | M = 1, M = 0 | weight(1) = 1 ≤ e^κ iff κ ≥ 0; row sums 0 ≤ e^κ; strut(0) = 2·strut(0) | true | none |
| 2.9(e), Check | A = 0; A = booked(A′); band (1, 2), t = 1 | htB ≤ c.y − c.x − 1/Ej_0 ≤ c.y; b = 2, 1/a = 1, t = 1 below slotCap, μ = log 2 ≥ 1/Slack_590000000 | holds | none |
| 2.10 Checks | U = ⊥; x = 1 | restrict = ⊥, mass 0, 0 = 0·res x; res 1 = 1 | true | none |
| 2.11 Checks | plain plates; unit = 0 | Sync (1)–(4), (6) from GoodCut (2), (3), (5), (6), (7); quotient 0 ≤ₐ limit(c) > 0 | true | none |
| 2.12(e) | the settings with sharp = EjS_54 | G ≤ sharp is (b)(8); the two relations on T and n are (b)(9); the supplier's settings ask nothing else of sharp | legitimate | none |
| 2.12(f), Checks | G = EjS_17 | Ej_14 < Ej_17 moderate at of(Ej_17); res(Ej_12) > 0 as Ej_12 ≥ 2; amount(U, U) = 0 | holds | none |
| 2.13(b), bounded | dim U₁ − dim U₀ | res W·(mass U₁ − mass U₀) = unit·res W with unit = amount(b) | agrees with 2.11(c)(6) | none |
| 2.13 Check (3), (f) | cashBound − floor | μν + K0·self/10⁸ = μν + target/10⁶; bound 99·target/10⁶; (5), (6) from 2.9(e) | holds | none |
| Constants of Layer 2 | each row against the sections it names | Ej_14, Slack_590000000, Slack_580000000, Slack_600000000, Ej_12, 1/Ej_0, 10⁹, 1/100, 1/10⁸, 1, 50, 1/10⁴, EjS_17, EjS_54 | table and sections agree | none |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.14 | IdelicReciprocityCountsAndCyclotomicClassGroups §1.2 | yes, on main under `TauCetiRoadmap/ShortGRH/` | yes: §1.2(e), the integers of norm below 1 under an embedding into an ultrametric normed ℚ_p-algebra field form a prime above p, with equivalent valuation | ℂ_p is such a field |
| 0.14 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes, at its open head | yes: §3.6(a), for K Galois, Unram(K, p) if and only if e_p = 1; Unram and diffLog in its Conventions | it states no inertia at an embedding and no sum of the local differents |
| 0.14 | PressureLawsAndTaggedPackets (Conventions) | yes, at its open head | yes: R_K = log abs(d_K)/n_K | |
| 1.2 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes | yes, through 0.14 | |
| 1.2 | PressureLawsAndTaggedPackets (Conventions) | yes | yes, through 0.14 | |
| 1.1–1.6, 2.7–2.13 (Dependencies) | RestrictionSpacesOfStations §§1.1–1.7, 5.18, 5.19 | accepted design on the board's main branch | yes: §1.1 row height as log⁺ of the row-sum size; §1.2(c) a common clearer below any r above the common price; §1.3 guards by weights; §1.5 Gal nonempty, rd, Ram, §1.5(b) log p ≥ 1/2; §1.6 apartness, §1.6(b) nt ≤ m(n) < nt + 1, self > 0; §1.7(b)–(d) K0 ≥ 1, L nonempty, the menu light at u, 1 ≺ T and T⁴ ≺ n at sharp, the fits; §5.18(a); §5.19(a), (c) | read in this pass |
| 1.1–1.6, 2.7–2.13 (Dependencies) | RestrictionSpacesOfStationsPartII §§1.1–1.6, 2.7, 3.8–3.10, 3.13, 3.16, 5.19 | accepted design on the board's main branch | yes: §1.1 widths, live, floorWide, ledge, d; §1.2(b)–(d) sizes, Pass, diff, step and their laws; §1.4(b)–(c) X(s) = V(μ_s), freeness; §1.5; §1.6(b); §2.7 the operations and Flies, FliesB, FliesV, Sub, ver; section page (1)–(9), cold page (1)–(13), flight page (1)–(12) with Coherent, sepBill, ratioBill | every clause number used in the routes of 1.3–1.6 matches |
| 1.1, 1.2, 1.5, 2.7, 2.9, 2.12 (Dependencies) | HyperfiniteLengthCategories §§2.4, 2.5, 3.6, 3.7, 4.9 | accepted design on the board's main branch | yes: §4.9(d) legal functions carry plots to plots; §3.6(c) internal finiteness | headings read; §4.9 opened |
| 1.2, 1.3, 1.5, 1.6, 2.7–2.13 (Dependencies) | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 1.4, 2.6, 2.7, 4.10, 4.12, 5.14 | accepted design on the board's main branch | yes: §1.1(a)–(b) the four relations; §1.2(b)–(d), tiny at G passes to G′ ≤ G; §1.4(b) mid; §2.7(d) small types; §4.12(b) Σ_s(res ∘ g) = res of the hyperfinite sum; §5.14(d)–(e) Slack_i decreasing and infinite, Ej_j increasing, Ej_j ≥ 2 | |
| 1.3, 1.5, 2.7–2.11 (Dependencies) | HyperfiniteLengthCategoriesPartIII §§2.4, 2.6, 2.7, 3.9, 3.10, 3.12–3.14, 4.15–4.17 | accepted design on the board's main branch | yes: §3.13(a) injective iff dim X ≤ rank, surjective iff dim Y ≤ rank, and the two bijectivity criteria used in 1.5(g) | headings read; §3.13 opened |

Dependency check, as run:

    depcheck: 138 roadmaps, 679 edges, 0 problem(s)

Section check, as run:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
    sections: 0 finding(s) against dfb5fd60829e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Neither reads the five family suppliers, which no needs line names (round 1, settled above).

## Verified sound

- Declarations read: 3 of 3 (one definition with a real body, two theorems with `sorry`), and the module docstring. No `set_option`, no `lemma`, no sorry'd data, four Mathlib imports, no roadmap import. Headline theorems: evaluation below and above the critical width (1.5(e)–(g)) and tolls and gap bills (1.6(d)–(f)) are not statable at the pins and the docstring names them with the missing carriers; inertia at an embedding is stated. No stand-in, no padding.
- Targets read: 14 sections, every clause, every route; 34 Checks and 3 convention witnesses evaluated against their statements, none false, none vacuous.
- Pinned declarations opened: Mathlib `Ideal.inertia`, `Ideal.mem_inertia`, `Ideal.card_inertia_eq_ramificationIdxIn` (domains, finite, flat, separable residue fields at p), `Ideal.ramificationIdxIn`, `NumberField.discr_ne_zero`, `NumberField.rootDiscr`, `NumberField.not_dvd_discr_iff_isUnramifiedIn`, `Nat.prod_factorization_pow_eq_self`, `Real.log_nat_eq_sum_factorization`, `PadicComplex`, `Matrix.smul_eq_diagonal_mul`, `Matrix.smul_eq_mul_diagonal`, `Nat.le_ceil`, `Nat.ceil_lt_add_one`; Tau Ceti `Ideal.isUnramifiedIn_iff_forall_inertia_eq_bot`, `Ideal.isUnramifiedAt_iff_inertia_eq_bot_of_isMaximal` (TauCeti/NumberTheory/RamificationInertia/Unramified.lean). Each exists and states what the README says of it.
- Locators verified: 8. OAI26TSF §16.1.3 (p. 438), Definition 16.9 (p. 441), Definition 16.12 and Theorem 16.13 (p. 443), §16.4 (p. 451); OAI26BSD Definition 3.31 and the paragraph after it (p. 52); Mil20 the ramification groups and Theorem 7.58 (printed pp. 130–131; the inertia group by |σα − α| < 1 at Mil20 line 5730). OAI26lib Rectangle/Scalar.lean: the 17 declaration names of 1.1 are all there.
- Sibling citations checked: 5 on needs lines; the section ids of the five designs (table above); the disambiguation pointers to PressureLawsAndTaggedPacketsPartII §3.10 (inner tolls), PressureLawsAndTaggedPacketsPartIV §2.2 (reels, with flights, bills and quotes), SimultaneousArithmeticRealizationPartIII §§0.19 and 2.12 (rebasing and upgrades; minting) and RestrictionSpacesOfStations §4.15 (quotes) exist with those subjects.
- Ownership: no roadmap on main or at an open head states inertia read at an embedding into ℂ_p, or the sum of the local differents; 0.14 says where it belongs (the end of Layer 3 of PressureLawsAndTaggedPacketsPartIII, a roadmap still in a pull request) and is stated here, and the one record of `additions.json` names this roadmap as its supplier with the id and the layer heading the README carries. No name of `Suggested.lean` is declared by another roadmap.
- Policy: the pull request changes only this package's folder; no gap, no pull-request number, no process narrative, no library line number and no machine path in the README, the Lean file or `sources.toml`.
- Filed text: 13 sections compared (board issue 41562), with the scope, status and purpose paragraphs; departures: none.

## Filed text

| filed section (board issue 41562) | here | carried |
| --- | --- | --- |
| §1 | 1.1 | same; (b′) added beside (b), which is said to follow from it |
| §2 | 1.2, with 0.14 | reworded: the hypothesis of (c) is the one field of PlaceAPI that the filed route names, written out; status as filed; (c′) added beside it |
| §§3–6 | 1.3–1.6 | same (letters y′, A′, m′, m″ for w, B, n, o) |
| §§7–11 | 2.7–2.11 | same (κ for u in 2.7; Ψ and c′ for q and d in 2.9) |
| §12 | 2.12 | same (U₀, U₁ for L, U); (f) added |
| §13 | 2.13 | same (Φ for r); (f) added |

The end goal of the filed purpose (the rank identity that RankAndOrderOfVanishing states, reached through the sixth part of the family) is the one the Summary names. Citations as filed follow the family's texts to the ids k.n of the designs.

## Beyond the filed text

Section 0.14 with its Checks, the three declarations of `Suggested.lean`, 1.1(b′), 1.2(c′), 2.12(f), 2.13(f), the Conventions (numbering tables, constants, witnesses), all Checks, the Mil20 citations, the supplier contracts and the list of consumers. Each was reviewed above; none is untrue or unsourced.

## Not verifiable

- That the five family suppliers keep the ids cited: their texts are accepted designs, and a package of any of them can still renumber a clause. The citations are to be resolved again when those packages exist.
- OAI26lib beyond Rectangle/Scalar.lean: the other 20 files were not available to this pass, so the declaration names the README gives for them, and the field-by-field agreement of 2.7–2.13 with the library, rest on round 1 (pass a opened all 21) and on the filed text.
- The list of downstream consumers: those roadmaps are on the board at the target stage, with no text stating what they use.
- Elaboration: I ran no Lean; the signatures are the recorded elaborated ones.
- The reason for leaving the family's sections off the needs lines: I did not repeat the probe that the repair reports.

## Source issues

- none

## For the human reviewers

- **Licence.** Layer 2 restates the structures of OAI26lib field for field with all constants (2.12(b) and the class Rooted, 2.13(d) and MeshLaw, in EllipticRank/Rebase/Contract.lean), as the filed text asks; `sources.toml` records the library as Apache-2.0.
- **Licence.** The two theorems of `Suggested.lean` have the statement shape of `card_padInertia` and `unram_iff_inertia` in openai/math, lean/OAI/NumberTheory/RankCircuits/Place/Inertia.lean (per round 1); names and carriers differ.
- **Not tested.** OAI26lib has the largest share of the locators (14 of 24); this pass read one of its 21 files, so wording and arrangement against the other 20 rest on round 1's comparison.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e4cd8df798114ab66dd8fe62963898b08fe7d239", "job": "RT-RestrictionSpacesOfStationsPartIII~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x67"} -->
