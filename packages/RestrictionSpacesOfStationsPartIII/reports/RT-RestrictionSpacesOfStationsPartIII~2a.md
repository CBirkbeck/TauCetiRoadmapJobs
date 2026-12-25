<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45624#issuecomment-8078045430 -->
Red team round 2 pass a (claude) of e4cd8df

Verdict: accepted

**Source independence:** 31 passages compared with 4 sources (OAI26TSF §16.1.3, Definitions 16.9 and 16.12, Theorem 16.13; OAI26BSD Definition 3.31 and the paragraph after it; Mil20 §7 before Lemma 7.57; the docstrings of OAI26lib Rebase/Contract, Offer, Result, Sync and Dense/Grid, Bill against README 2.7–2.13), none shared beyond six consecutive words ("when the increase in width covers", a one-clause rule); largest share OAI26lib, 14 of 27 source citations counted by section (OAI26TSF 8, OAI26BSD 2, Mil20 3); contents compared with the file list of OAI26lib (it has no table of contents): 1.2 and 1.6 split Rectangle/Permit.lean, 2.12 and 2.13 split Rebase/Contract.lean, 1.3, 1.6 and 2.9 each join two files, and the order is the one the needs 1.1 → 1.2 → 1.6, 1.3 and 1.4 → 1.5, 2.8 → 2.9, 2.7 → 2.10 → 2.11–2.13 force: independent.

**Research link:** Layers 1–2 are the station-plate calculus and rebasing contracts behind §16.1 of OpenAI (2026), *Finiteness of Tate–Shafarevich groups*, and §3.4.1 of OpenAI (2026), *On the Birch and Swinnerton-Dyer Conjecture*, both unrefereed; Layer 0 is classical ramification theory (Milne 2020, Theorems 3.35 and 7.58). Rests on the README and on the texts as opened.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib (openai/math at 25d68c0, 21 files opened), which carries every headline target and central notion. Field: algebraic number theory and a nonstandard linear calculus, mathematics. No cited author matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; two format notes, none blocking. Every finding and correction of round 1 is repaired or settled at this head, and no repair introduced an error. The full pass was run again: the three Lean declarations, the 14 sections with all their clauses, the 34 Checks and 3 convention witnesses, every supplier id and lettered clause, every library locator and the three manuscripts' locators. Nothing stated is false, unowned or weaker than filed.

Source independence: 31 passages compared with 4 sources (OAI26TSF §16.1.3, Definitions 16.9 and 16.12, Theorem 16.13; OAI26BSD Definition 3.31 and the paragraph after it; Mil20 §7 before Lemma 7.57; the docstrings of OAI26lib Rebase/Contract, Offer, Result, Sync and Dense/Grid, Bill against README 2.7–2.13), none shared beyond six consecutive words ("when the increase in width covers", a one-clause rule); largest share OAI26lib, 14 of 27 source citations counted by section (OAI26TSF 8, OAI26BSD 2, Mil20 3); contents compared with the file list of OAI26lib (it has no table of contents): 1.2 and 1.6 split Rectangle/Permit.lean, 2.12 and 2.13 split Rebase/Contract.lean, 1.3, 1.6 and 2.9 each join two files, and the order is the one the needs 1.1 → 1.2 → 1.6, 1.3 and 1.4 → 1.5, 2.8 → 2.9, 2.7 → 2.10 → 2.11–2.13 force: independent.

Research link: Layers 1–2 are the station-plate calculus and rebasing contracts behind §16.1 of OpenAI (2026), *Finiteness of Tate–Shafarevich groups*, and §3.4.1 of OpenAI (2026), *On the Birch and Swinnerton-Dyer Conjecture*, both unrefereed; Layer 0 is classical ramification theory (Milne 2020, Theorems 3.35 and 7.58). Rests on the README and on the texts as opened.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib (openai/math at 25d68c0, 21 files opened), which carries every headline target and central notion. Field: algebraic number theory and a nonstandard linear calculus, mathematics. No cited author matches the pull request's author.

## Round 1, finding by finding

- **Pass b, F01 (P1; answered "disputed"): the two family roadmaps had no text.** Settled; the reason given holds. RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartII and HyperfiniteLengthCategories with its Parts II and III now each have an accepted design on the board's main branch (`packages/<Name>/design/README.md`), and the board's main `merge-order/ORDER.txt` lists all five before this roadmap. I read the five designs and checked, by script and then by reading, every id this README cites: 30 ids of RestrictionSpacesOfStationsPartII, 20 of RestrictionSpacesOfStations, 9, 21 and 23 of HyperfiniteLengthCategories and its Parts II and III. Every id is a heading there, and every lettered clause cited exists under its heading. The clause numbers used in the routes agree with the designs: SectionPage (1)–(9), ColdPage (1)–(13) and FlightPage (1)–(12) of RestrictionSpacesOfStationsPartII §§3.8–3.10 read as 1.3–1.6 use them (witnesses in the adversarial table).
- **Pass b, F02 (P2), and pass a, C01 (answered "not actionable in this package").** Settled; I do not re-raise it. The reason (the section check refuses a citation of a roadmap that is neither on main nor in an open roadmap pull request) is a fact of the tools that the repair tested, and the citations stand, signed and section by section, in the two Dependencies paragraphs. I compared them with the text by script: every family section cited in a section's statement or route is listed for that section in its layer's Dependencies (one Check-only exception, N01). The dependency check sees five more edges with the board's main order than with this branch's (684 against 679), so the order of work does see the family.
- **Pass a, C02, and pass b, C01: `log_rootDiscr_eq_sum` is one library lemma.** Repaired. `Suggested.lean` has three declarations; the Formal-statements bullet now reads "The laws of 0.14(b) follow from the factorisation of |disc K| in a few lines and are stated in the README only", and the route of 0.14(b) names Mathlib `Real.log_nat_eq_sum_factorization`, which exists at the pin (`Mathlib/Analysis/SpecialFunctions/Log/Basic.lean`). No name of the README is left undeclared.
- **Pass a, N01: locators in the References cited by no section.** Repaired: "Cited: §16.1.3 (p. 438), Definition 16.9 (p. 441), Definition 16.12 and Theorem 16.13 (p. 443), all in §16.1 (from p. 436), and §16.4 (from p. 451)". §16.4 begins on the page with running head 451 (OAI26TSF line 22502) and is cited in the Scope.
- **Pass a, N02: two Checks use sections outside their needs.** Repaired: "No statement of Layer 2 uses a section of Layers 0 and 1" with the sentence "Two Checks compare with sections that the statements they test do not use: the first Check of 2.7 with 1.3(c), and the second Check of 2.11 with the price clause of 2.13(b)".
- **Pass b, C02: the locator of the integral action.** Repaired: 1.3 cites "the paragraph after Definition 3.31 (p. 52)" (OAI26BSD lines 2514–2515), and 1.5 "Definition 3.31 and the paragraph after it" (the isomorphism at the critical width is at line 2512).
- **Pass b, C03: `placeAPI` is a theorem.** Repaired: "which the library's theorem placeAPI proves" (0.14), "the theorem placeAPI supplying that argument" (1.2). Place/API.lean declares `class PlaceAPI : Prop` with nine fields, the second being `unram_iff`; the hypothesis of 1.2(c) is that field.
- **Pass b, N01: the consumer's id for the inertia criterion.** Repaired: "The inertia criterion at an embedding, on which 1.2(c′) rests, is 0.14(a)(iii); 1.2(c′) itself has no sub-clauses."
- **Pass b, N02: the description of Definition 16.12.** Repaired: 2.10 now starts from the library's cut, which "stands for one member of a natural pair of cuts"; the source's list of conditions is gone (compared again with OAI26TSF lines 22089–22095: no run of more than four words).

No repair introduced an error: the changed sentences were recomputed (rows marked "repair" in the adversarial table).

## N01 — The second Check of 2.8 uses a supplier section that the Dependencies of Layer 2 do not list for 2.8

"One column is the mask relation" (line 369) compares with MM of RestrictionSpacesOfStationsPartII §3.13; the Dependencies give 2.8 only §§1.4 and 2.7 of that roadmap, and the sentence on Checks there names two other Checks. Add §3.13 "for the Check only" to that sentence.

## N02 — The Check "A clearing scalar" of 1.1 means the nonzero elements of 2·ℤ[i]

Line 140 says the elements of 2·ℤ[i] have houses at least log 2; 0 has house 0 and is excluded only by the "b ≠ 0" of 1.1(b). Writing "the nonzero elements" makes the sentence true as it stands.

## Declarations of `Suggested.lean`

| declaration | context (binders in its own signature; the file has no `variable`) | README | values computed | result |
| --- | --- | --- | --- | --- |
| `IsInertialAt` (def, real body) | `(p : ℕ) [Fact p.Prime] {K} [Field K] (v : K →+* ℂ_[p]) (σ : K ≃ₐ[ℚ] K)` | 0.14, definition | ℚ(i), p = 2, σ = conjugation c, x = a + bi with a, b in ℤ_(2): ‖v(cx) − v(x)‖ = ‖2b‖ ≤ 1/2 < 1, holds. p = 3, x = i: ‖−2i‖ = 1, fails. p = 5, 𝔭_v = (2 + i), x = 2 + i: ‖−2i‖ = 1, fails. σ = 1: 0 < 1 always. Wrong model "σ preserves ‖v(·)‖" holds for c at p = 3 and is excluded by x = i | agrees with README |
| `card_isInertialAt_eq_ramificationIdxIn` | `[Field K] [NumberField K] [IsGalois ℚ K] (v : K →+* ℂ_[p])` | 0.14(a)(ii) | ℚ(i): p = 2 gives 2 = e₂; p = 3 gives 1 = 1; p = 5 gives 1 = 1. K = ℚ: 1 = 1. Cubic of discriminant −23 at 23: 1 automorphism, `ramificationIdxIn` reads the index of a chosen prime (1 or 2), excluded by `IsGalois` | true as typed |
| `not_dvd_discr_iff_forall_isInertialAt_eq_one` | same | 0.14(a)(iii) | ℚ(i): p = 2, 2 ∣ −4 and c ≠ 1 inertial (both sides false); p = 3 and 5, both sides true. K = ℚ, disc 1: both true. Cubic −23: left false, right true, excluded by `IsGalois` | true as typed |

Headline theorems of the README: evaluation below and above the critical width (1.5(e)–(g)), tolls and gap bills (1.6(d)–(f)), inertia at an embedding (0.14(a)(ii)–(iii)). The third is stated; the first two are named in the module docstring as not statable (station parameters, plates, internal types, scales and length categories are in neither pinned library; I searched both for the carriers). No stand-in, no `set_option`, no `lemma`, no sorry'd data, imports are four Mathlib modules. Neither theorem is one library lemma: both need the reading 0.14(a)(i), which neither library has.

## The adversarial pass

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.14(a)(i), converse direction | x = a/b, b ∉ 𝔭_v, σ in the inertia group | σx − x = ((σa − a)b − a(σb − b))/(b·σb); numerator in 𝔭_v, ‖v(b·σb)‖ = 1 | holds | none |
| 0.14(a)(ii)–(iii) | as in the table above | as above | holds; "Galois" needed and present | none |
| 0.14(b) | ℚ(i), s = {2}; ℚ(√−3), s = {3}; ℚ, s = ∅; ℚ(i), s = {3, 5} | 2·log 2/2 = 0.693147 = log 4/2; (log 3)/2 = 0.549306; 0 = 0; 0 ≠ 0.693147 | holds; s must contain the primes of the discriminant | none |
| 0.14(b) route (repair) | `Real.log_nat_eq_sum_factorization` at n = 4, 3, 1 | 1.386294 = 2·log 2; log 3; 0 = empty sum | holds | none |
| Conventions, ≲ against ≲_G | x = 1/v(sharp), G < sharp | 1 ≤ v(sharp)¹·x, so x is not tiny at sharp; v(G)ⁿ·x < 1 for all n | ≲_G holds, ≲ fails | none |
| 1.1(a), Check | ℚ(i), x = 1/2 | row sum 1/2, log⁺(1/2) = 0 = home(1/2) | holds | none |
| 1.1(b), (b′), Check | x = 1/2, b = 2 | house(2) = log 2, rowHt(1) = 0, price = (log 2)/n; (b) is (b′) at r = price + 1/n > price | holds (wording: N02) | none |
| 1.2(a) | OkLocal at (w∘σ⁻¹, σ) and at (w, σ) | ‖w σ⁻¹σ(A_σ,ij)‖ = ‖w(A_σ,ij)‖; ‖w(σ(A_σ,ij))‖ = IntegralAt at w∘σ | both directions hold | none |
| 1.2(c), (c′), Check | ℚ(i): A = 1 at σ = 1, 0 at c | p = 2: c inertial, A_(v,c) = 0 ≠ 1, not coherent, Ram(2); p = 5: only 1 inertial, coherent | holds | none |
| 1.2(d), Check | ℚ(i) | diff(2) = log 2 = rd, other terms 0 | holds | none |
| 1.3(e) at m = 1 | logSize(1) = 0 | SectionPage (9) at (0, x, x); conclusion is the last claim of 1.3(c) | consistent | none |
| 1.4(b), Check | b = 2 | price(scalar 2) ≤ (log 2)/n, moderate at d; Full as 2 ≠ 0 | holds | none |
| 1.5(a), (b) | ColdPage (7) at A = 1, (8) at x = μ_s and μ_t | ev(s, μ_s)∘vx(x, μ_s, 1) = ver(s, 1)∘ev(s, x); resX(s, t)∘ev(s, μ_t) = id | hold | none |
| 1.5(c), Check | t = s, res x ≥ 2·res μ_s > 0, unit > 0 | rank unit·res μ_s against 2·unit·res μ_s | apartness needed | none |
| 1.5(e)–(g), Checks | res μ_s = res μ_t = 1 (t = 2, ℓ = 1/2), res x = 3, 2 | rank 2·unit, dim V = 3·unit, dim target 2·unit: surjective, not injective; at 2 bijective | holds | none |
| 1.6(b) | integral-permit model Flies ⟺ OkLocal(p^(shift m − shift m′)·A) | twist keeps shift m − shift m′; P(e)·A·P(−e) = A | consistent with FlightPage (4), (9) | none |
| 1.6(d), Checks | n = 10, s.t = 1/4, p = 2, ℚ(i) | ord = 3, fares 0.207944 and 0.415888, toll 0.623832 ≤ 0.35·5·log 2 = 1.213008; with n·s.t integral, toll = 3·s.t·log 2 > 2·s.t·log 2 | holds; the smaller bound fails | none |
| 1.6(e) | X ≤ 0; X > 0 | step = 0, fare = 0 ≥ X; ⌈Xn/log p⌉ < Xn/log p + 1 gives fare < X + log p/n | holds | none |
| 1.6(f) | shapes 2, 1, 0 of ratio, sep, canon; FlightPage (12), (11), (10) | shift m₁ = ratioBill + sepBill + shift m′ ≤ shift m; shift twist(canon, shift m′) = shift m′ | holds | none |
| 2.7, Checks | M = 1, M = 0 | row weight sum 1 = e⁰, scoped iff κ ≥ 0; 0 ≤ e^κ; strut(0) = 2·strut(0) | holds | none |
| 2.8, Checks | I empty; I a point | kernel = 0 × ker ev(s, y); ev(s, y)v = br(s, A)(ev(s, x)u) | holds | N01 |
| 2.9(e), Checks | client with band (1, 2), t = 1; A = 0 | μ = 1·log 2 ≥ 1/quoteMesh; htB(0) = 0 ≤ c.y as c.y ≥ floorWide > 1 | holds | none |
| 2.10, Checks | U = ⊥, plain plates | restrict = ⊥, mass 0, 0 = 0·res x; res 1 = 1 | holds | none |
| 2.11, Checks | unit = 0 | quotient 0 ≤ limit(c) > 0 (ν, self > 0, K0 ≥ 1, c.y > 0) | holds | none |
| 2.12(f) | G = EjS_17 | cardinality Ej_14 ≤ Ej_17, moderate at G; small at G means internally finite with moderate cardinality | holds | none |
| 2.12, Checks | b = (U, U); Ej_12 at G = EjS_17 | amount 0, mints nothing; res(Ej_12) ≥ 2 > 0 | hold | none |
| 2.13(f), Checks | clause (3) of the mesh law | cashBound − floor = μν + (K0/10⁸)·self = μν + target/10⁶; (3) ⟺ μν ≤ 99·target/10⁶ | holds | none |
| Layer 2 against the library | Rooted (10 clauses), Watered, Span, gain, Paid, Mint, sheets, Rolling, Sound, GainLaw, MeshLaw, Upgrade, Client, Buys, target, cashBound, Sale, Saturated, QuoteSheet, Net, GoodCut, Total, Bounded, limit, MeshSale, Sync, RadixSync, GridMotor, GridAction, emitCols, maskCols, bill | constants 10⁹, 600000000, 590000000, 580000000, Ej 0, 12, 14, 17, 54, 1/100, 1/10⁸, 1/10⁴, 50 and every quantifier agree | same | none |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.14 | IdelicReciprocityCountsAndCyclotomicClassGroups §1.2 | yes, on main | yes: §1.2(e), the prime of an embedding into an ultrametric normed ℚ_p-algebra field, and the equivalence of valuations | ℂ_p is such a field |
| 0.14 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes, at its open head | yes: §3.6(a), for K Galois, Unram(K, p) if and only if e_p = 1 | Unram and diffLog are in its Conventions |
| 0.14 | PressureLawsAndTaggedPackets (Conventions) | yes, at its open head | yes: R_K = log abs(d_K)/n_K | |
| 1.2 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes | yes | through 0.14 |
| 1.2 | PressureLawsAndTaggedPackets (Conventions) | yes | yes | through 0.14 |
| 1.1–1.6, 2.7–2.13 (Dependencies) | RestrictionSpacesOfStations §§1.1–1.7, 5.18, 5.19 | yes, accepted design on the board's main | yes: guards (§1.3), log p ≥ 1/2 (§1.5(b)), μ = t·ℓ, ν, self > 0 and n·t ≤ m(n) < n·t + 1 (§1.6(b)), settings and fits (§1.7(c)–(d)) read | 20 ids |
| 1.1–1.6, 2.7–2.13 (Dependencies) | RestrictionSpacesOfStationsPartII §§1.1–1.6, 2.7, 3.8–3.10, 3.13, 3.16, 5.19 | yes, accepted design on the board's main | yes: widths and live slots (§1.1), sizes, Pass, step (§1.2(b)–(d)), the three pages clause by clause | 30 ids |
| 1.1, 1.2, 1.5, 2.7, 2.9, 2.12 (Dependencies) | HyperfiniteLengthCategories §§2.4, 2.5, 3.6, 3.7, 4.9 | yes, accepted design on the board's main | headings and lettered clauses exist | 9 ids |
| 1.2–1.6, 2.7–2.13 (Dependencies) | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 1.4, 2.6, 2.7, 4.10, 4.12, 5.14 | yes, accepted design on the board's main | yes: the four relations (§1.1(a)), small types (§2.7(d)), Slack and Ej (§5.14(d)–(e)) read | 21 ids |
| 1.3, 1.5, 2.7–2.11 (Dependencies) | HyperfiniteLengthCategoriesPartIII §§2.4, 2.6, 2.7, 3.9, 3.10, 3.12–3.14, 4.15–4.17 | yes, accepted design on the board's main | headings and lettered clauses exist | 23 ids |

Dependency check, as run with this branch's order and with the board's main order:

    depcheck: 138 roadmaps, 679 edges, 0 problem(s)
    depcheck: 138 roadmaps, 684 edges, 0 problem(s)

No UPWARD, CYCLE or moved line. Section check, as run (the pull-request number in its first line left out):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (at 2c122f3)
    sections: 0 finding(s) against dfb5fd60829e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Verified sound

- Declarations read: 3 of 3 (1 definition, 2 theorems), with the module docstring; compared with their elaborated types. I ran no Lean.
- Targets read: 14 sections, 56 lettered clauses; 34 Checks and 3 convention witnesses recomputed, none false, none vacuous.
- Pinned declarations opened: Mathlib `Ideal.inertia` and `Ideal.mem_inertia` (`Mathlib/RingTheory/Ideal/Defs.lean`), `Ideal.card_inertia_eq_ramificationIdxIn` and `Ideal.ramificationIdxIn` (`Mathlib/NumberTheory/RamificationInertia/Galois.lean`; finite flat, separable residue fields), `NumberField.discr`, `NumberField.discr_ne_zero`, `NumberField.rootDiscr`, `NumberField.not_dvd_discr_iff_isUnramifiedIn`, `Nat.prod_factorization_pow_eq_self`, `Real.log_nat_eq_sum_factorization`, `padicValInt`, `PadicComplex`, `Matrix.smul_eq_diagonal_mul`, `Matrix.smul_eq_mul_diagonal`, `Nat.le_ceil`, `Nat.ceil_lt_add_one`; Tau Ceti `Ideal.isUnramifiedIn_iff_forall_inertia_eq_bot` and `Ideal.isUnramifiedAt_iff_inertia_eq_bot_of_isMaximal` (`TauCeti/NumberTheory/RamificationInertia/Unramified.lean`). All exist as described.
- Locators verified: Mil20 Theorem 3.35, §7 with the inertia group G₀ (line 5731) and Theorem 7.58, Proposition 8.10; OAI26TSF §16.1.3 (line 21851), Definition 16.9 (line 21989, running head 441, with the bounds 2tR_p/a and tℓ/a at lines 21994 and 22000), Definition 16.12 and Theorem 16.13 (lines 22089, 22096, running head 443), §16.4 (line 22502, running head 451); OAI26BSD Definition 3.31 (line 2509, running head 52). OAI26lib: all 21 files of the References opened; every declaration name of every Locator line (196 names) is declared in the file named, none of the files contains `sorry` or `axiom`; `RebaseDone` is "for every rooted z a sound rolling family with a further condition `SoundScan`", as 2.13 says.
- Sibling citations checked: 5 on needs lines; 103 ids of the five family designs with their lettered clauses; ownership searched by object ("inertial at", the class of place data, the sum formula of the root discriminant) in the roadmaps on main, the open heads and the board's designs: no second owner. RestrictionSpacesOfStationsPartII §3.10 defines the predicate "inertial at v" inside the definition of coherent; 0.14 proves what it equals, and no text proves that elsewhere.
- Policy: the change is the package's folder only; no supplier addition is made (0.14 is stated here because its natural owner is still an open pull request, and the README says where it belongs); no pull-request numbers, process words, machine paths or extraction line numbers in the README, the Lean file or the manifest; every section has a locator and a needs line.
- Filed text: 13 sections compared; departures: none. §2(c) is carried with the one field of the class of place data written out as its hypothesis and keeps its status "T1 given" that hypothesis; (b′), (c′), 2.12(f) and 2.13(f) stand beside the filed clauses, which stay.

## Not verifiable

- The Downstream consumers list: the roadmaps named there are board packages at the target or design stage, and their texts may still change what they use.
- That the five family designs keep the cited ids through their own packaging: they are designs, not yet packages.
- Elaboration: I ran no Lean in this pass and relied on the elaborated types given to me.

## Beyond the filed text

Section 0.14 with its Checks, the three declarations of `Suggested.lean`, 1.1(b′), 1.2(c′), 2.12(f), 2.13(f), the Conventions (numbering tables, constants, witnesses), all Checks, the Mil20 citations, the supplier contracts and the consumers' list. Each was reviewed above; none is untrue or unsourced.

## Source issues

- none

## For the human reviewers

- **Port order.** At this head `merge-order/ORDER.txt` lists this roadmap without its five family suppliers; the board's main order has them before it. They are accepted designs, not yet on the roadmap repository.
- **Licence.** `card_isInertialAt_eq_ramificationIdxIn` and `not_dvd_discr_iff_forall_isInertialAt_eq_one` have the statement shape of `card_padInertia` and `unram_iff_inertia` in openai/math, `lean/OAI/NumberTheory/RankCircuits/Place/Inertia.lean`; names and carriers differ.
- **Licence.** Layer 2 restates the structures of `EllipticRank/Rebase/*.lean` field by field with their constants, as the filed text asks; `sources.toml` records the library as Apache-2.0.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e4cd8df798114ab66dd8fe62963898b08fe7d239", "job": "RT-RestrictionSpacesOfStationsPartIII~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
