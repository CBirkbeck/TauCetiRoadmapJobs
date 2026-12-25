<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45624#issuecomment-8076233670 -->
Red team round 1 pass a (claude) of ef14615

Verdict: accepted

**Source independence:** 13 passages compared with 4 sources (OAI26TSF §16.1.3, Definitions 16.9 and 16.12, Theorem 16.13; OAI26BSD Definition 3.31; Mil20 Theorems 3.35 and 7.58, Proposition 8.10; the docstrings of OAI26lib Rebase/Offer, Sync, Result, Contract and Place/Inertia against README 2.9–2.13 and the docstrings of `Suggested.lean`), none copied; longest shared run 6 words ("when the increase in width covers", README 1.3 and 2.7 against OAI26BSD line 2514), a one-clause rule. Largest share OAI26lib, 14 of the 24 source citations counted by section (OAI26TSF 7, OAI26BSD 2, Mil20 1). Contents compared with OAI26lib (a folder of files, no table of contents): 1.2 and 1.6 each split Rectangle/Permit.lean and join it to another file, 1.3 joins Routing and Slice, 2.9 joins Offer with part of Budget, 2.12 and 2.13 split Contract.lean; the order is the one the needs force (1.2 after 1.1, 1.5 after 1.3 and 1.4, 1.6 after 1.2, 2.9 after 2.8, 2.11 after 2.7, 2.9, 2.10, 2.13 after 2.12): independent.

**Research link:** Layers 1–2 are the station-plate calculus and rebasing contracts behind §16.1 of OpenAI (2026), *Finiteness of Tate–Shafarevich groups*, and §3.4.1 of OpenAI (2026), *On the Birch and Swinnerton-Dyer Conjecture*, both unrefereed preprints; Layer 0 is classical ramification theory (Milne 2020, Theorems 3.35 and 7.58). Rests on the README and on the three texts as opened.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib (openai/math at 25d68c0, 21 files opened), which carries every headline target and central notion. Field: algebraic number theory and a nonstandard linear calculus, mathematics. No cited author matches the pull request's author.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding; two small corrections and two format notes, none blocking. Every statement, Check and convention was recomputed (tables below); every library declaration named was opened at the pins; all 21 files of the formal library and the three texts were opened at their locators; every cited section of the eight supplier roadmaps was opened where that roadmap now stands. One matter is for the humans who port: five of the eight suppliers exist only as designs on the board (last section).

Source independence: 13 passages compared with 4 sources (OAI26TSF §16.1.3, Definitions 16.9 and 16.12, Theorem 16.13; OAI26BSD Definition 3.31; Mil20 Theorems 3.35 and 7.58, Proposition 8.10; the docstrings of OAI26lib Rebase/Offer, Sync, Result, Contract and Place/Inertia against README 2.9–2.13 and the docstrings of `Suggested.lean`), none copied; longest shared run 6 words ("when the increase in width covers", README 1.3 and 2.7 against OAI26BSD line 2514), a one-clause rule. Largest share OAI26lib, 14 of the 24 source citations counted by section (OAI26TSF 7, OAI26BSD 2, Mil20 1). Contents compared with OAI26lib (a folder of files, no table of contents): 1.2 and 1.6 each split Rectangle/Permit.lean and join it to another file, 1.3 joins Routing and Slice, 2.9 joins Offer with part of Budget, 2.12 and 2.13 split Contract.lean; the order is the one the needs force (1.2 after 1.1, 1.5 after 1.3 and 1.4, 1.6 after 1.2, 2.9 after 2.8, 2.11 after 2.7, 2.9, 2.10, 2.13 after 2.12): independent.

Research link: Layers 1–2 are the station-plate calculus and rebasing contracts behind §16.1 of OpenAI (2026), *Finiteness of Tate–Shafarevich groups*, and §3.4.1 of OpenAI (2026), *On the Birch and Swinnerton-Dyer Conjecture*, both unrefereed preprints; Layer 0 is classical ramification theory (Milne 2020, Theorems 3.35 and 7.58). Rests on the README and on the three texts as opened.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib (openai/math at 25d68c0, 21 files opened), which carries every headline target and central notion. Field: algebraic number theory and a nonstandard linear calculus, mathematics. No cited author matches the pull request's author.

## C01 — The needs lines of 1.3 and 2.8 hold a sentence, and no needs line names the five roadmaps that Layers 1 and 2 rest on

A reader, and the tools that build the merge order from the needs lines, see 1.3 and 2.8 as needing nothing, and see 1.1–1.6 and 2.7–2.13 as independent of RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartII and HyperfiniteLengthCategories with its Parts II and III. The needs lines of 1.3 (line 204) and 2.8 (line 362) read "only sections of the family's suppliers, listed in the Dependencies of this layer"; the citations themselves stand, signed and section by section, in the two `### Dependencies` paragraphs (lines 325 and 545), and I confirmed each of them (table below). The Conventions bullet "Needs lines and Dependencies" says this openly, so nothing is hidden, and nothing stated is false.

The cause is that those five roadmaps are, today, neither on main, nor in an open roadmap pull request, nor in the merge order: they are designs on the board. So this cannot be repaired inside the package now. When the five have a place in the merge order, the citations of each section move from the Dependencies paragraph onto its needs line, and the two sentences go. Until then the text may stay as it is.

## C02 — The sum formula `log_rootDiscr_eq_sum` is one Mathlib lemma after a change of index set

As an acceptance test it asks almost nothing of the library this roadmap plans. At the pin, `NumberField.rootDiscr_def` (Mathlib/NumberTheory/NumberField/Discriminant/Basic.lean) rewrites the left side as log of |disc K| to the power 1/[K : ℚ], and `Real.log_nat_eq_sum_factorization` (Mathlib/Analysis/SpecialFunctions/Log/Basic.lean) is log n = Σ over the factorization of n of t·log p; what remains is `Real.log_rpow` and enlarging the support to s, where the hypotheses `hs` and `hdvd` give zero terms. The README itself calls the proof of 0.14(b) a division by n_K after the factorisation, and the filed text (§2, Classification, board issue 41562) calls it elementary.

It would be deleted from `Suggested.lean`, the README keeping 0.14(b) as it stands with its Checks; the two inertia statements are the tests of Layer 0 that need new work (the reading 0.14(a)(i) is in neither library). In the route of 0.14(b), `Real.log_nat_eq_sum_factorization` would also be the natural declaration to name beside `Nat.prod_factorization_pow_eq_self`. If the authors hold the formula to be a headline, it is true as typed and may stay.

## N01 — Three locators in the References are cited by no section

The References (lines 632–633) list OAI26TSF §16.1 (p. 436) and §16.1.8 (p. 442) and OAI26BSD §3.4.1 (p. 50) under "Cited:"; the body cites §16.1.3, Definitions 16.9 and 16.12, Theorem 16.13 and Definition 3.31 only. The three locators are correct (checked); say "the surrounding sections" or cite them where the comparison is made.

## N02 — Two Checks use sections their needs lines do not list

The first Check of 2.7 (line 351) uses 1.3(c), and the second Check of 2.11 (line 462) points forward to 2.13(b); neither is on the needs line or marked as used by the Check only, and the Dependencies of Layer 2 says that no section of Layer 2 uses a section of Layers 0 and 1. Add "(1.3, for the Check only)" and "(2.13, for the Check only)", or reword the sentence of the Dependencies to "no statement of Layer 2".

## Verified sound

Counts: 5 declarations read (1 definition, 3 theorems, the module docstring), 14 sections with 57 lettered clauses read, 11 locators verified in the three texts and the 21 library files opened (195 declaration names matched by file), 34 Checks and 3 convention witnesses recomputed, 13 declarations of Mathlib and 2 of Tau Ceti opened at the pins, 51 sibling citations checked (5 on needs lines, 46 section-by-roadmap pairs in the Dependencies).

### Declarations of `Suggested.lean`

| declaration | context (binders in its own signature) | README | values computed | result |
| --- | --- | --- | --- | --- |
| `IsInertialAt` | `(p) [Fact p.Prime] {K} [Field K] (v : K →+* ℂ_[p]) (σ : K ≃ₐ[ℚ] K)`; no section variable | 0.14, definition | ℚ(i), p = 2, σ = conjugation: x = a + bi with a, b in ℤ_(2), ‖v(σx) − v(x)‖ = ‖2b‖ ≤ 1/2 < 1, holds. p = 3: x = i gives ‖−2i‖ = 1, fails. σ = 1: ‖0‖ = 0 < 1, holds always | the intended object; the decomposition-group variant is excluded by p = 3 |
| `card_isInertialAt_eq_ramificationIdxIn` | adds `[NumberField K] [IsGalois ℚ K]` | 0.14(a)(ii) | ℚ(i): p = 2 gives 2 = e_2; p = 3 gives 1 = e_3 (inert); p = 5 with 𝔭_v = (2 + i) gives 1 = e_5. K = ℚ: 1 = 1. Without Galois: cubic of discriminant −23 at 23, left 1, e differs by prime (1 and 2), so the hypothesis is needed and present | true as typed; same generality |
| `not_dvd_discr_iff_forall_isInertialAt_eq_one` | same | 0.14(a)(iii) | ℚ(i): 2 ∣ −4 and conjugation inertial (both sides false); 3 ∤ −4 and only 1 inertial (both true); 5 likewise. K = ℚ, disc 1: both true. Cubic −23 at 23: left false, right true, so Galois is needed and present | true as typed |
| `log_rootDiscr_eq_sum` | `(K) [Field K] [NumberField K] (s) (hs) (hdvd)` | 0.14(b) | ℚ(i), s = {2}: log 4^(1/2) = 0.693147 = 2·log 2/2. ℚ(√−3), s = {3}: 0.549306 both sides. ℚ, s = ∅: log 1 = 0 = empty sum. s = {3, 5} for ℚ(i) violates `hdvd` (0 ≠ log 2). Without `hs`, s = {2, 4} for ℚ(i) gives log 2 + 1·log 4/2 = 2·log 2 ≠ log 2, so `hs` is needed and present | true as typed; see C02 |

I ran no Lean; the binders are read from the file, which is reported to elaborate with three `sorry` warnings. `Real.log (rootDiscr K)` typechecks because `NumberField.rootDiscr` is real-valued at the pin; `a * b / c` parses as (a·b)/c, the README's v_p·log p/n_K.

### Adversarial pass, README statements

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.14(a)(i) route | x = a/b, b ∉ 𝔭_v | σx − x = ((σa − a)b − a(σb − b))/(b·σb): numerator in 𝔭_v, denominator a unit at v | holds | none |
| 0.14(b) | ℚ(i), ℚ(√−3), ℚ; p ∤ D | log 2 = 0.693147; (log 3)/2 = 0.549306; 0; v_p(D) = 0 | holds | none |
| 0.14 Checks (4) | as written | −2i has ‖·‖ = 1 at 3 and at (2 + i); disc(x³ − x − 1) = 4 − 27 = −23 | all true | none |
| Witness ≲ against ≲_G | x = 1/v(sharp), G < sharp | tiny at G: v(sharp) > v(G)^n for all n, which is G < sharp; not tiny at sharp: 1/v(sharp) < 1/v(sharp) fails | true | none |
| Witness twists | powMat(p, −1) from m to m | FlightPage (6) at m′ = m gives OkLocal(vertical(p, scalar(1/p))), but ‖v(1/p)‖ = p > 1 | true | none |
| 1.1(a) | x = 1/2, x = 0, x = 1 | ht(scalar(1/2)) = log⁺(1/2)/n = 0; scalar(0) = 0 not Full, and Full asked only for x ≠ 0 | holds | none |
| 1.1(b), (b′) | r = price + 1/n; r ≤ price | strict r > price is what the supplier's clearing clause takes (commonPrice < r); (b) is r = price + 1/n with n > 0 | holds | none |
| 1.1 Checks | ℚ(i), x = 1/2 | clearing b lie in 2ℤ[i], house ≥ log 2, b = 2 gives log 2; price = (log 2)/n | true | none |
| 1.2(a)–(c′) | ℚ(i), p = 2 and p = 5 | A = (1 at σ = 1, 0 at c): A_(v, c) = 0 ≠ 1 = A_(v, 1) at 2 (ramified, not coherent); at 5 only 1 is inertial (coherent) | holds; (c′) = (c) with 0.14(a)(iii) | none |
| 1.2(d) | ℚ(i) | Σ diff = log 2 = rd; diff(p) ≤ rd by nonnegative terms | holds | none |
| 1.3(a)–(f) | m = 1 in (e); x ≤ y and y < x in (c) | logSize(1) = 0 and natMat(1) = 1 give (c); in (c), y < x gives v(y) ≤ v(x) and dim v(x) ≤ dim v(y), so equality | holds | none |
| 1.4(a)–(b) | A = 0, b = 2 | br(s, 0) = 2·br(s, 0) so 0; price(scalar 2) ≤ (log 2)/n, moderate | holds | none |
| 1.5(a)–(g) | one-point I; t = s; res μ_s = res μ_t = 1 with res x = 2, 3 | t = s: rank unit·res μ_s against the formula's 2·unit·res μ_s (apartness needed); res x = 3: rank 2·unit < dim V = 3·unit, target 2·unit (surjective, not injective); res x = 2: bijective | holds | none |
| 1.6(d) | n = 10, s.t = 1/4, p = 2, ℚ(i) | ord = 3; fares 0.207944 and 0.415888; toll 0.623832 ≤ 0.35·5·log 2 = 1.213008 | holds | none |
| 1.6(d) constants | n·s.t integral | toll = 3·s.t·log 2 > 2·s.t·log 2 (the smaller bound fails), ≤ 5·s.t·log 2 | true | none |
| 1.6(e) | X ≤ 0; X > 0 | step = 0, fare 0 ≥ X; X ≤ fare ≤ X + log p/n; load bound uses log p ≥ 1/2 and diff ≤ rd | holds | none |
| 1.6(f) | chain of modes | shape m ≤ 2 and shift m₁ ≤ shift m for clause (10); clauses (12), (11) twisted | holds | none |
| 2.7 Checks | M = 1, M = 0 | weight(1) = 1 ≤ e^κ iff κ ≥ 0; row sums 0 ≤ e^κ for all κ | true | none |
| 2.8 Checks | I empty, I a point | copi over ∅ is 0; one column gives the relation of MM | true | none |
| 2.9(e) | A = 0; A = booked(A′) | htB ≤ c.y − c.x − 1/Ej_0 ≤ c.y since c.x ≥ floorWide > 0 | holds | none |
| 2.9 Check, clients | band (1, 2), t = 1 | b ≤ 2a, μ = log 2 ≥ 1/Slack_590000000 (infinite), floorWide < ledge | true | none |
| 2.10 Checks | U = ⊥, x = 1 | restrict(⊥, x) = den = ⊥, dim 0 = 0·res x; res 1 = 1 | true | none |
| 2.11 Checks | plain plates; unit = 0 | Sync (1)–(4), (6) from GoodCut (2), (3), (5), (6), (7); quotient 0 ≤ limit(c) with ν, self > 0, K0 ≥ 1, c.y > 1 | true | none |
| 2.12(f) and Checks | G = EjS_17 | Ej_14 < Ej_17 (1 ≺_(Ej_14) Ej_17), v(of(Ej_17)) equivalent to Ej_17; Ej_12 ≥ 2 not tiny; amount(U, U) = 0 | holds | none |
| 2.13(f) and Checks | b = (U, U); clause (3) | gain = 0; cashBound − floor = μν + target/10⁶, so (3) is μν ≤ 99·target/10⁶ | holds | none |
| Constants of Layer 2 (8 rows) | each against Rebase/Offer, Result, Contract | Ejbits_14, Slack_590000000, Slack_580000000, Slack_600000000, Ej_12, 1/Ej_0, 10⁹, 1/100, 1/10⁸, 50, 1/10⁴, EjS_17, EjS_54 | all agree | none |

### Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.14 | IdelicReciprocityCountsAndCyclotomicClassGroups §1.2 | yes, on main, clause (e) | yes: the prime of an embedding into a p-adic normed field and the equivalence of valuations | ℂ_p is such a field |
| 0.14 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes, open head 2c122f3, clause (a) | yes: Unram(K, p) iff e_p = 1 for K Galois | |
| 0.14 | PressureLawsAndTaggedPackets (Conventions) | yes, open head | yes: R_K = log abs(d_K)/n_K | |
| 1.2 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes | yes, through 0.14 | |
| 1.2 | PressureLawsAndTaggedPackets (Conventions) | yes | yes, through 0.14 | |
| 1.1–1.3, 1.5, 1.6, 2.7, 2.9, 2.10, 2.12 (Dependencies) | RestrictionSpacesOfStations §§1.1–1.7, 5.18, 5.19 | design on the board, head 0f1cd90 | yes: §1.2(c) clearer at any bound above the common price; §1.3 guards by weights; §1.5(b) log p ≥ 1/2; §1.6(b) n·t ≤ m(n) < n·t + 1, ν, self > 0; §1.7(b)–(d) K0 ≥ 1, settings, fits; §5.18(a); §5.19(a), (c) | design, not accepted |
| 1.1–1.6, 2.7–2.13 (Dependencies) | RestrictionSpacesOfStationsPartII §§1.1–1.6, 2.7, 3.8–3.10, 3.13, 3.16, 5.19 | design on the board, head d58d6e2 | yes: SectionPage (1)–(9), ColdPage (1)–(13) and FlightPage (1)–(12) carry the clause numbers the routes use; §3.10 Coherent, sepBill, ratioBill; §3.13 MM, booked, PricePage; §5.19 plus slots, onMiddle, AirPage | design under review; written after the package, the ids agree |
| 1.1, 1.2, 1.5, 2.7, 2.9, 2.12 (Dependencies) | HyperfiniteLengthCategories §§2.4, 2.5, 3.6, 3.7, 4.9 | design on the board, head b8bf133 | yes: [n] and internal cardinality in §3.6(c), internal log in §3.7(c) | design, not accepted |
| 1.2, 1.3, 1.5, 1.6, 2.7–2.13 (Dependencies) | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 1.4, 2.6, 2.7, 4.10, 4.12, 5.14 | design on the board, head c84f4eb | yes: tiny at G passes to G′ ≤ G (§1.2(d)); res x ≤ res y iff x ≤ₐ y (§2.6(b)); hsum in §4.10(b); Σ_s(res ∘ g) = res hsum_s g (§4.12(b)); Slack and Ej in §5.14(d)–(e) | design, not accepted |
| 1.3, 1.5, 2.7–2.11 (Dependencies) | HyperfiniteLengthCategoriesPartIII §§2.4, 2.6, 2.7, 3.9, 3.10, 3.12–3.14, 4.15–4.17 | design on the board, head 67ae22b | yes: hull §3.9(d); descent §3.10(a); rank–nullity §3.12(c); dimension criteria §3.13(a); copi §4.16(c); dim of a product §4.17(d) | design, not accepted |

Pinned declarations opened: Mathlib `Ideal.inertia`, `Ideal.mem_inertia` (RingTheory/Ideal/Defs.lean), `Ideal.card_inertia_eq_ramificationIdxIn`, `Ideal.ramificationIdxIn` (NumberTheory/RamificationInertia/Galois.lean), `NumberField.rootDiscr`, `NumberField.discr_ne_zero`, `NumberField.not_dvd_discr_iff_isUnramifiedIn` (NumberTheory/NumberField/Discriminant), `Nat.prod_factorization_pow_eq_self`, `PadicComplex`, `Matrix.smul_eq_diagonal_mul`, `Matrix.smul_eq_mul_diagonal`, `Nat.le_ceil`, `Nat.ceil_lt_add_one`; Tau Ceti `Ideal.isUnramifiedIn_iff_forall_inertia_eq_bot`, `Ideal.isUnramifiedAt_iff_inertia_eq_bot_of_isMaximal` (TauCeti/NumberTheory/RamificationInertia/Unramified.lean). Each states what the README says of it.

Ownership: no roadmap on main or at an open head states inertia at an embedding into ℂ_p or the sum of the local differents (searched by object); 0.14 is stated here with the sentence saying where it belongs, PressureLawsAndTaggedPacketsPartIII being an open pull request; the record in `additions.json` names this roadmap as its supplier. No name of `Suggested.lean` is declared by another roadmap.

Sources: Mil20 Theorem 3.35 (printed p. 60, line 2667), the ramification groups and Theorem 7.58 (pp. 130–131, lines 5725–5760), Proposition 8.10 and the diagram (pp. 139–140, lines 6066–6085); OAI26TSF §16.1 (p. 436), §16.1.3 (p. 438, line 21851), Definition 16.9 (p. 441, line 21989: depths 2tR_p/a and tℓ/a), §16.1.8 (p. 442), Definition 16.12 and Theorem 16.13 (p. 443, lines 22089–22102); OAI26BSD §3.4.1 (p. 50), Definition 3.31 (p. 52, line 2509). OAI26lib: the 21 files at commit 25d68c0; the definitions of 2.9–2.13 agree field by field with Rebase/Offer, Sync, Result and Contract; `toll_le`, `sub_gapBill`, `coherent_unram` (with the field `PlaceAPI.unram_iff`), `unram_iff_inertia`, `card_padInertia`, `rdLog_sum`, `placeAPI`, `RebaseDone` and `rebase_done` (unconditional) are as the README describes.

Policy: the pull request changes only the package folder; no pull-request number, process word or machine path in the README or the Lean file; `theorem` throughout; no `set_option`; every section has a locator and a needs line.

Dependency check:

    depcheck: 138 roadmaps, 679 edges, 0 problem(s)

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
    sections: 0 finding(s) against c9a65af34d0a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Neither check reads the five family suppliers, which no needs line names (C01).

Headline theorems: evaluation below and above the critical width (1.5(e)–(g)) and tolls and gap bills (1.6(d)–(f)) are not statable at the pins and are named in the module docstring with the missing carriers; inertia at an embedding and the local differents (0.14) are stated. No stand-in, no sorry'd data.

Filed text: 13 sections compared, with the Scope, status and ownership paragraphs; departures: none. §2(c) is carried with the one field of PlaceAPI that the filed route names written out as its hypothesis, the filed text describing the class in words only; the filed statement follows from it and keeps its status. Short references are followed to the ids the suppliers now carry; file-and-line locators became declaration names. Beyond the filed text: Layer 0 (0.14), 1.1(b′), 1.2(c′), 2.12(f), 2.13(f), the Checks, Mil20 and the Lean file; each is true and sourced or derived.

## Not verifiable

- That the five family suppliers will keep the ids cited: their designs are not accepted, and a repair of any of them can renumber a clause.
- The Downstream consumers list: the roadmaps named there are on the board at the target stage, with no text that states what they use.
- The homonyms "plate of VerticalFluxReduction" and the reels of PressureLawsAndTaggedPacketsPartIV §2.2 were checked only as far as the section headings; VerticalFluxReduction has no text to open.
- Elaboration: I ran no Lean in this pass.

## Questions for the author

- `IsInertialAt` takes `[Field K]` alone, and `K ≃ₐ[ℚ] K` needs `Algebra ℚ K`. At the pin I found that instance only as `DivisionRing.toRatAlgebra`, under `[CharZero R]` (Mathlib/Algebra/Algebra/Rat.lean). The file is reported to elaborate, so an instance is found; I could not see which. If it is not the intended one, would `[CharZero K]` in the definition's signature make its context explicit?

## Source issues

- none

## For the human reviewers

- **Port order.** Five suppliers (RestrictionSpacesOfStations I–II, HyperfiniteLengthCategories I–III) are board designs, absent from main and from `merge-order/ORDER.txt`; this roadmap is at line 548, and Part I's design names suppliers at lines 586 and 608.
- **Licence.** Layer 2 restates the structures of OAI26lib field for field in the library's order (2.12(b) and class Rooted, 2.13(d) and MeshLaw, in Rebase/Contract.lean), as the filed text asks; `sources.toml` records the library as Apache-2.0.
- **Licence.** `not_dvd_discr_iff_forall_isInertialAt_eq_one` and `card_isInertialAt_eq_ramificationIdxIn` have the statement shape of `unram_iff_inertia` and `card_padInertia` in openai/math, lean/OAI/NumberTheory/RankCircuits/Place/Inertia.lean; names and carriers differ.
- **Scope.** 1.1(b′), 1.2(c′), 2.12(f) and 2.13(f) are the package's own corollaries, in no source; the README says so and gives each a complete route.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ef14615d913d5b73965e3bf9e137c1501a2f2087", "job": "RT-RestrictionSpacesOfStationsPartIII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
