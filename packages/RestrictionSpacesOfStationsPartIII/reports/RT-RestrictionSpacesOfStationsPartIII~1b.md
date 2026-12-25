<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45624#issuecomment-8076171590 -->
Red team round 1 pass b (claude) of ef14615

Verdict: needs_changes

**Source independence:** 16 passages compared with 4 sources, none shared beyond four consecutive words (N02); largest share OAI26lib, 14 of 14 sections carry its locators against 7 for OAI26TSF, 2 for OAI26BSD and 1 for Mil20; contents compared with the file list of OAI26lib: sections follow the library's files but not one to one (Permit.lean is split between 1.2 and 1.6, Contract.lean between 2.12 and 2.13, and 1.2, 1.3, 1.6, 2.9 each merge two or more files), and the order is the one the needs 1.2 → 1.6, 1.3 and 1.4 → 1.5, 2.8 → 2.9, 2.7 → 2.10 → 2.11–2.13 force; the sectioning is the filed text's.

**Research link:** Layers 1 and 2 restate parts of the formal library behind OpenAI, "Finiteness of Tate–Shafarevich groups…" (2026) §16.1 and "On the Birch and Swinnerton-Dyer Conjecture…" (2026) §3.4.1, both unrefereed, which the README's Summary says serve the rank identity of RankAndOrderOfVanishing; Layer 0 is classical ramification theory (Milne 2020). Rests on the README and the sources opened.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): published mathematics, personal mathematics and importance are met for Layers 1–2, carried by github.com/openai/math at 25d68c0 (ten files opened, unrefereed). Field: number theory, passes. Layer 0 is classical (Mathlib; Milne's course notes, author's page, 2020). No cited author matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) Every section of Layers 1 and 2 cites sections of RestrictionSpacesOfStations and RestrictionSpacesOfStationsPartII, and neither roadmap has a README on main, in an open pull request or on the board

   An implementer of 1.1–1.6 or 2.7–2.13 cannot open a single one of the cited definitions (station parameters, plates, printings, the pages, `Pass`, `Flies`, `sepBill`, the slots): the citations `RestrictionSpacesOfStations §§1.1–1.7, 5.18, 5.19` and `RestrictionSpacesOfStationsPartII §§1.1–1.6, 2.7, 3.8–3.10, 3.13, 3.16, 5.19` name headings that no text carries. I looked on the roadmap repository's main (no folder of either name under `TauCetiRoadmap/` or `Completed/`), in the 140 open roadmap pull requests whose heads were given to me (neither name occurs), and on the board: `packages/RestrictionSpacesOfStations/` and `packages/RestrictionSpacesOfStationsPartII/` hold only the filed text and the triage, at this head and on the board's main. The ids used here are the numbering each triage recommends ("the minor id is the filed number", `packages/RestrictionSpacesOfStations/target.md` and `packages/RestrictionSpacesOfStationsPartII/target.md`), so they are a forecast of headings, not headings. Neither roadmap is in `merge-order/ORDER.txt`, so neither is "earlier in the merge order"; this roadmap stands there directly after PressureLawsAndTaggedPacketsPartIII. The same holds, in a weaker form, for HyperfiniteLengthCategories and its Parts II and III: they are absent from main, from the open pull requests and from the merge order, but each has an accepted design on the board's main (`packages/HyperfiniteLengthCategories*/design/README.md`), and all 27 section ids cited here exist there with the content used (table below).

   What I could check, I checked against the filed texts of the two missing roadmaps: the clauses of the section page (1)–(9), the cold page (1)–(13), the flight page (1)–(12), `sepBill`, `ratioBill`, the laws of Part II §2(c)–(d), the guards of Part I §3 and the slots of Part I §6 are used here as filed. So the mathematics is consistent with what is planned; what is missing is the text to cite.

   The smallest repair is not a change of wording. Either the package waits until RestrictionSpacesOfStations and RestrictionSpacesOfStationsPartII (and the three HyperfiniteLengthCategories parts) are packages placed before it in the merge order, and each `§k.n(x)` is then checked against the headings they actually carry; or the README says, in the Conventions bullet "Citations of the family", that these ids are the ones the two triages recommend and are to be re-resolved when those packages exist. The first is the repair that makes the citations hold; which of the two is acceptable is a sequencing decision (see the human reviewers' section).

2. **F02** (P2) The `*Needs:*` lines omit every section of the five family suppliers, so the dependency of 1.1–1.6 and 2.7–2.13 on them is stated only in prose

   The roadmap repository reads `*Needs:*` lines to build the order of work (its README, "State each section's inputs in a `*Needs:*` line" and "Keep the `*Needs:*` paragraph to needs"), and a section with its own line does not take needs from the layer's `Dependencies` block. Here the Conventions bullet "Needs lines and Dependencies" (line 40) moves all citations of RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartII and HyperfiniteLengthCategories I–III out of the needs lines. The result: 1.5 uses the cold page clauses (2), (7) and (8) of RestrictionSpacesOfStationsPartII §3.9 and rank–nullity of HyperfiniteLengthCategoriesPartIII §3.12(c) in its route, and its line (line 268) reads `1.3; 1.4`; 1.1 (line 133) and 2.7 (line 345) list Mathlib only; and the lines of 1.3 (line 204) and 2.8 (line 362) hold no need at all but the remark "only sections of the family's suppliers, listed in the Dependencies of this layer". A reader of the needs graph sees Layers 1 and 2 as depending on nothing outside this roadmap but PressureLawsAndTaggedPacketsPartIII, and when the family's Parts I–II exist nothing will order this roadmap after them. The dependency check I ran reports no edge to any of the five (output below), which is this defect, not a clean bill.

   Repair: on each needs line of 1.1–1.6 and 2.7–2.13, list the supplier sections that the layer's `Dependencies` paragraph now gives for that section, in the form `RestrictionSpacesOfStationsPartII §§1.1, 1.2, 2.7 and 3.9; HyperfiniteLengthCategoriesPartIII §§3.10, 3.12 and 3.13` (name, then a signed list), and replace the remark in the lines of 1.3 and 2.8 by that list. The `Dependencies` paragraphs can stay as the summary they are.

**Summary.** No mathematical error was found: every statement, Check and worked value of the three layers was recomputed (table below), the four Lean declarations are true as typed and agree with README 0.14, and every source locator opened supports its claim. The two findings are about supply. Layers 1 and 2 rest, in every section, on two roadmaps that have no text anywhere (R01), and the `*Needs:*` lines leave out all five suppliers of the family, so the order of work cannot see those edges (R02). Three small corrections and two format notes, none blocking.

## C01 — The sum formula `log_rootDiscr_eq_sum` is the prime factorisation of one integer and asks an implementer for little

In `Suggested.lean` (line 87) the number field enters only through the integer disc K: the statement is Mathlib's `Real.log_nat_eq_sum_factorization` (`Mathlib/Analysis/SpecialFunctions/Log/Basic.lean`) at |disc K|, with the support of the factorisation enlarged to s and both sides divided by [K : ℚ]. As a test of the finished roadmap it adds nothing to the two inertia statements. It would be reasonable to delete it from `Suggested.lean`; README 0.14(b) keeps the statement and its route.

## C02 — OAI26BSD Definition 3.31 defines the critical width; the integral action is in the paragraph after it

In the comparison paragraph of 1.3 (line 202) the README cites "Definition 3.31 (p. 52), for an integral action when the increase in width covers the cost". The definition (OAI26BSD line 2509) is of the critical width of a list of slots; the sentence about basis and vertical matrices acting integrally stands in the paragraph that follows it on the same page (OAI26BSD lines 2514–2515). "The paragraph after Definition 3.31 (p. 52)" would send the reader to the right sentence. The use of the same locator in 1.5 (line 266) is correct.

## C03 — `placeAPI` is a theorem of the library, not a declared instance

0.14 (line 90) says "the library's class PlaceAPI, whose instance is placeAPI", and 1.2 (line 165) "with the instance placeAPI". In `RankCircuits/Place/Complete.lean` it is `theorem placeAPI : PlaceAPI`, a closed term of the class that is passed where an instance is wanted. "whose closed term is placeAPI" says what the file has.

## N01 — LocalDifferentsThroughEmbeddings' triage still names the inertia criterion by an id this README does not have

`packages/LocalDifferentsThroughEmbeddings/target.md` cites "RestrictionSpacesOfStationsPartIII 1.2(c′)(i)"; here the criterion is 0.14(a)(iii) and 1.2(c′) has no sub-clause. Nothing to change in this package; a line for it in the numbering table of the Conventions would spare the consumer a search.

## N02 — The description of OAI26TSF Definition 16.12 in 2.10 runs through the definition's conditions in the source's order

Line 411 lists the six conditions of the definition in one sentence, in the order of OAI26TSF lines 22089–22095, sharing no more than four consecutive words ("of the fine length"). It is a list of hypotheses and I do not count it as copied; writing it from the library's side only ("the manuscript's cuts are pairs chosen in every section and slot; the library's is one zone …") would remove the resemblance.

## Suggested.lean declarations

| declaration | context | README | computed | result |
| --- | --- | --- | --- | --- |
| `IsInertialAt` (def, real body) | own binders `p`, `[Fact p.Prime]`, `{K} [Field K]`, `v : K →+* ℂ_[p]`, `σ : K ≃ₐ[ℚ] K`; no section variable | 0.14, definition | ℚ(i), p = 2, σ = c: ‖v(cx) − v(x)‖ = ‖2b‖ ≤ 1/2 < 1, holds; p = 3, x = i: ‖−2i‖ = 1, fails; p = 5, x = 2 + i: ‖−2i‖ = 1, fails. Wrong model "σ preserves ‖v·‖" holds at p = 3 and is excluded by x = i | agrees |
| `card_isInertialAt_eq_ramificationIdxIn` | `[NumberField K] [IsGalois ℚ K]` in the signature | 0.14(a)(ii) | ℚ(i): p = 2 gives 2 = e₂; p = 3 gives 1 = 1; p = 5 gives 1 = 1. K = ℚ: 1 = 1. Cubic of discriminant −23 (not Galois): 1 ≠ e = 2 at one prime, excluded by `IsGalois` | true as typed |
| `not_dvd_discr_iff_forall_isInertialAt_eq_one` | same | 0.14(a)(iii) | ℚ(i): p = 2, 2 ∣ −4 and c ≠ 1 inertial (both sides false); p = 3, 5: 3, 5 ∤ 4 and only 1 inertial (both true). K = ℚ: disc 1, both true. Cubic −23: left false, right true, excluded by `IsGalois` | true as typed |
| `log_rootDiscr_eq_sum` | `[NumberField K]`, `s : Finset ℕ`, `hs` (members prime), `hdvd` | 0.14(b) | ℚ(i), s = {2}: log 4^(1/2) = 0.693147 = 2·log 2/2. ℚ(√−3), s = {3}: 0.549306 both sides. ℚ, s = ∅: 0 = 0. ℚ(i), s = {3, 5}: 0 ≠ log 2, excluded by `hdvd`. s = {4} for disc 16: `padicValInt 4 16 = 2` would give a wrong term, excluded by `hs` | true as typed (C01) |

No section binder can be lost: the file has no `variable` line and every hypothesis is in the declaration's own signature. I ran no Lean build.

## The adversarial pass

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.14(a)(i) | σ in inertia ⇒ inertial, x = a/b, b ∉ 𝔭_v | numerator (σa − a)b − a(σb − b) ∈ 𝔭_v, ‖v(b·σb)‖ = 1 | holds | none |
| 0.14(a)(ii)–(iii) | ℚ(i) at 2, 3, 5; ℚ; cubic −23 | as in the table above | holds; Galois needed | none |
| 0.14(b) | ℚ(i), ℚ(√−3), ℚ, s missing a prime | log 2; (log 3)/2 = 0.549306; 0; 0 ≠ log 2 | holds | none |
| Conventions, ≲ against ≲_G | x = 1/v(sharp), G < sharp | x ≤ v(G)^(−k) for all k; x > v(sharp)^(−2) | tiny at G, not at sharp | none |
| 1.1(a), Check | ℚ(i), x = 1/2 | row sum 1/2, log⁺ = 0 = home(1/2) | holds | none |
| 1.1(b), (b′), Check | x = 1/2 | clearers 2ℤ[i]∖0, house ≥ log 2, b = 2: rowHt(1) = 0; price = (log 2)/n | holds | none |
| 1.2(a)–(b) | vertical(p, A) constant in σ | A_(v,gσ) = A_(v,σ) trivially | holds | none |
| 1.2(c), (c′), Check | ℚ(i), A = 1 at σ = 1, 0 at c | p = 2: A_(v,c) = 0 ≠ 1; p = 5: only g = 1 | incoherent at 2, coherent at 5 | none |
| 1.2(d) | ℚ(i) | Σ diff = log 2 = rd; diff ≤ rd | holds | none |
| 1.3(c) | x ≲_G y with y < x | v(y) ≤ v(x), dim V(x) ≤ dim V(y), so equal | holds | none |
| 1.3(e) | m = 1 | ℓ = 0, reduces to (c) | holds | none |
| 1.4 | br(s, 0) | br(0) = br(0) + br(0) | 0 | none |
| 1.5(a)–(b) | cold page (7) at A = 1, (8) at x = μ_s, μ_t | ev(s, μ_s)∘vx = ev(s, x); res(s,t)∘ev(s, μ_t) = id | holds | none |
| 1.5(c), Check | t = s (not apart: b ≤ a fails) | rank unit·res μ_s against 2·unit·res μ_s | apartness needed | none |
| 1.5(e)–(g), Check | res μ_s = res μ_t = 1; res x = 3, 2 | rank 2·unit, dim V = 3·unit, dim target 2·unit; at 2 all equal | surjective not injective; bijective | none |
| 1.6(a)–(c) | powMat(p, −1) from twist(m, 1) to m; from m to m | flight page (6): p·(1/p) = 1 integral; (1/p) not integral | first flies, second not | none |
| 1.6(d), Check | n = 10, t = 1/4, p = 2, ℚ(i) | ord = 3, ⌈diff/log p⌉ = 1, fares 0.207944 and 0.415888, toll 0.623832 ≤ 0.35·5·log 2 = 1.213008 | holds | none |
| 1.6(d), wrong bound | n·t integral | toll = 3t·log 2 > 2t·log 2; ≤ 5t·log 2 | 2 and 3 are needed | none |
| 1.6(e) | X ≤ 0 | step = 0; load ≤ toll/log p + two loads + 1, toll/log p ≤ (t + 1)(4·rd + 3) from log p ≥ 1/2 | holds | none |
| 1.6(f) | shift of m₁ = ratioBill + sepBill + shift m′ | flight page (12) twisted, (11), (10) twice | composes | none |
| 2.7 Checks | M = 1, M = 0 | row weight 1 ≤ e^κ iff κ ≥ 0; 0 ≤ e^κ always; strut(0) = 2·strut(0) | hold | none |
| 2.9(e), Check | slot (1, 2), t = 1 | b ≤ 2a; μ = log 2; htB(booked) ≤ c.y − c.x − 1/Ej_0 | holds | none |
| 2.10 Checks | U = ⊥, x = 1 | restrict = ⊥, mass 0, 0 = 0·res x; res 1 = 1 | hold | none |
| 2.11 Checks | unit = 0 | quotient 0 ≤ limit(c) | MeshSale vacuous at unit 0, as said | none |
| 2.12(f), Checks | rooted z | Ej_14 ≤ Ej_17 moderate at EjS_17; res(Ej_12) > 0; amount(U, U) = 0 | hold | none |
| 2.13(b) bounded | dim U₁ − dim U₀ | res W·(mass U₁ − mass U₀) = unit·res W with unit = amount | consistent with 2.11(c)(6) | none |
| 2.13 Check (3) | cashBound − floor | μν + K0·self/10⁸ = μν + target/10⁶; bound 99·target/10⁶ | holds | none |
| 2.13(f) | roomy z | (5) from 2.9(e); (6) from c.y wide | holds | none |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.14 | IdelicReciprocityCountsAndCyclotomicClassGroups §1.2 | yes, on main under `TauCetiRoadmap/ShortGRH/` | yes: §1.2(e) gives the prime of an embedding into an ultrametric normed ℚ_p-algebra field and the equivalence of valuations | ℂ_p is such a field |
| 0.14 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes, at its open head | yes: §3.6(a), for K Galois, Unram(K, p) iff e_p = 1 | Unram and diffLog are in its Conventions, as cited |
| 0.14 | PressureLawsAndTaggedPackets (Conventions) | yes, at its open head | yes: R_K = log abs(d_K)/n_K | |
| 1.2 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes | yes | through 0.14 |
| 1.2 | PressureLawsAndTaggedPackets (Conventions) | yes | yes | through 0.14 |
| 1.1–1.6, 2.7–2.13 (Dependencies paragraphs) | RestrictionSpacesOfStations §§1.1–1.7, 5.18, 5.19 | no | not resolvable | R01; clauses agree with its filed text |
| 1.1–1.6, 2.7–2.13 (Dependencies paragraphs) | RestrictionSpacesOfStationsPartII §§1.1–1.6, 2.7, 3.8–3.10, 3.13, 3.16, 5.19 | no | not resolvable | R01; clauses agree with its filed text |
| 1.1–1.6, 2.7–2.13 (Dependencies paragraphs) | HyperfiniteLengthCategories §§2.4, 2.5, 3.6, 3.7, 4.9 | only in the accepted design on the board | yes for §§2.4, 3.6(c), 4.9 opened | R01 |
| 1.2–1.6, 2.7–2.13 (Dependencies paragraphs) | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 1.4, 2.6, 2.7, 4.10, 4.12, 5.14 | only in the accepted design on the board | yes: §2.6(b) (res monotone, 0 off the moderate elements), §2.7(d), §4.12(a)–(b), §5.14(d)–(e), §1.2(b)–(d), §1.4(b) opened | R01 |
| 1.3, 1.5, 2.7–2.11 (Dependencies paragraphs) | HyperfiniteLengthCategoriesPartIII §§2.4, 2.6, 2.7, 3.9, 3.10, 3.12–3.14, 4.15–4.17 | only in the accepted design on the board | yes: §§2.7(b), 3.9(c)–(d), 3.10(a)–(b), 3.12(a), (c), 3.13(a), 3.14(a), 4.16(c), 4.17(d) opened | R01 |

Dependency check, as run:

    depcheck: 138 roadmaps, 679 edges, 0 problem(s)

Section check, as run:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
    sections: 0 finding(s) against 00784b41b23d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Neither reports the family's suppliers because no needs line names them (R02).

## Verified sound

- Declarations read: 4 of 4 (1 definition with a real body, 3 theorems with `sorry`); no `set_option`, no `lemma`, no sorry'd data, imports are three Mathlib modules. Headline theorems: evaluation below and above the critical width (1.5(e)–(g)) and tolls and gap bills (1.6(d)–(f)) are not statable at the pins and are named so in the module docstring; inertia at an embedding is stated. No stand-in.
- Targets read: 14 sections, every clause; 34 Checks and 3 convention witnesses read against the statements, the numerical ones recomputed, none false, none vacuous.
- Pinned declarations opened: Mathlib `Ideal.inertia`, `Ideal.mem_inertia`, `Ideal.card_inertia_eq_ramificationIdxIn` (finite flat, separable residue fields), `Ideal.ramificationIdxIn`, `NumberField.rootDiscr` (|disc K|^(1/[K : ℚ])), `NumberField.discr_ne_zero`, `NumberField.not_dvd_discr_iff_isUnramifiedIn`, `Nat.prod_factorization_pow_eq_self`, `PadicComplex`, `Matrix.smul_eq_diagonal_mul`, `Matrix.smul_eq_mul_diagonal`, `Nat.le_ceil`, `Nat.ceil_lt_add_one`; Tau Ceti `Ideal.isUnramifiedIn_iff_forall_inertia_eq_bot`, `Ideal.isUnramifiedAt_iff_inertia_eq_bot_of_isMaximal`. All exist as described. Neither library has the reading at an embedding (searched for the predicate by object), so 0.14(a) is not a duplicate; no other roadmap on main or open states it.
- Locators verified: Mil20 Theorem 3.35 (printed p. 60), §7 "Ramification groups" with Theorem 7.58 (pp. 130–131, inertia group by |σα − α| < 1 at Mil20 line 5730), Proposition 8.10 and the diagram after it (pp. 139–140); OAI26TSF §16.1 (p. 436), §16.1.3 (p. 438), Definition 16.9 (p. 441), §16.1.8 (p. 442), Definition 16.12 and Theorem 16.13 (p. 443); OAI26BSD §3.4.1 (p. 50), Definition 3.31 (p. 52). OAI26lib at commit 25d68c0, ten files opened: Rectangle/Scalar, Permit, Eval, Gap; Place/API, Inertia, Complete; Rebase/Offer, Contract; Desk/Finale, Exit. Every declaration name the README gives for these files exists there; `toll_le`, `gapBill_fare`, `mod_gapBill`, `sub_toll`, `sub_gapBill`, `coherent_unram`, `unram_iff_inertia`, `card_padInertia`, `rdLog_sum`, the nine fields of `PlaceAPI`, and `Rooted`, `Watered`, `Span`, `sheets`, `Rolling`, `Sound`, `GainLaw`, `MeshLaw`, `RebaseDone` state what 1.2, 1.6, 0.14, 2.12 and 2.13 say, constants included.
- Sibling citations checked: 5 on needs lines, all hold; 27 section ids of the HyperfiniteLengthCategories designs, all exist; the disambiguation pointers to PressureLawsAndTaggedPacketsPartII §3.10, PressureLawsAndTaggedPacketsPartIV §2.2 and SimultaneousArithmeticRealizationPartIII §§0.19 and 2.12 exist at their open heads.
- Policy: the pull request changes only this package's folder; the one record of `additions.json` places 0.14 in this roadmap, with the sentence saying where it belongs, as the rule for a supplier that is still a pull request asks; no gap token, no pull-request number, no process narrative, no library line number in the README or the docstrings.
- Filed text: 13 sections compared; departures: none.

Source independence: 16 passages compared with 4 sources, none shared beyond four consecutive words (N02); largest share OAI26lib, 14 of 14 sections carry its locators against 7 for OAI26TSF, 2 for OAI26BSD and 1 for Mil20; contents compared with the file list of OAI26lib: sections follow the library's files but not one to one (Permit.lean is split between 1.2 and 1.6, Contract.lean between 2.12 and 2.13, and 1.2, 1.3, 1.6, 2.9 each merge two or more files), and the order is the one the needs 1.2 → 1.6, 1.3 and 1.4 → 1.5, 2.8 → 2.9, 2.7 → 2.10 → 2.11–2.13 force; the sectioning is the filed text's.

Research link: Layers 1 and 2 restate parts of the formal library behind OpenAI, "Finiteness of Tate–Shafarevich groups…" (2026) §16.1 and "On the Birch and Swinnerton-Dyer Conjecture…" (2026) §3.4.1, both unrefereed, which the README's Summary says serve the rank identity of RankAndOrderOfVanishing; Layer 0 is classical ramification theory (Milne 2020). Rests on the README and the sources opened.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): published mathematics, personal mathematics and importance are met for Layers 1–2, carried by github.com/openai/math at 25d68c0 (ten files opened, unrefereed). Field: number theory, passes. Layer 0 is classical (Mathlib; Milne's course notes, author's page, 2020). No cited author matches the pull request's author.

## Not verifiable

- The clauses cited from RestrictionSpacesOfStations and RestrictionSpacesOfStationsPartII, beyond their filed texts: no README exists to open (R01).
- OAI26lib files not opened: Rectangle/Diff (the fetch failed on the network), Routing, Slice, Vertical; Place/Product; Dense/Grid, Bill; Rebase/Budget, Sync, Result. The declaration names the README gives for 1.3, 1.4, 2.7, 2.8, 2.10 and 2.11 are unchecked; their statements were checked against the filed text only.
- That the file elaborates: I ran no Lean and read the signatures as text.
- Ownership against board packages on other board pull requests: only this checkout and the board's main were read.

## Questions for the author

- 1.5(d) uses dim X(s) = unit·res μ_s "with SectionPage in place of ColdPage", from the section page clause (2) at μ_s. This needs X(s) to be V(μ_s) as an object; the filed text of Part II reads that way (the cold page (1) calls ev(s, μ_s) the identity of X(s)), but I could not open the definition. Is it Part II §1.4?

## Beyond the filed text

Section 0.14 with its four Checks, the three theorems of `Suggested.lean`, 1.1(b′), 1.2(c′), 2.12(f), 2.13(f), the Conventions (numbering tables, constants of Layer 2, witnesses), all Checks, the Mil20 citations, the supplier contracts and the consumers' list. All were reviewed above; none is untrue or unsourced.

## Filed text

| filed section (board issue 41562) | here | carried |
| --- | --- | --- |
| §1 | 1.1 | same; (b′) added beside (b) |
| §2 | 1.2, with 0.14 | reworded: the hypothesis of (c) is written as the one field of PlaceAPI the filed route names, which every instance gives; status as filed; (c′) added beside it |
| §3 | 1.3 | same (letters y′, A′ for w, B) |
| §4 | 1.4 | same |
| §5 | 1.5 | same |
| §6 | 1.6 | same (modes m′, m″ for n, o) |
| §7 | 2.7 | same (κ for u) |
| §8 | 2.8 | same |
| §9 | 2.9 | same |
| §10 | 2.10 | same |
| §11 | 2.11 | same |
| §12 | 2.12 | same; (f) added |
| §13 | 2.13 | same; (f) added |

Citations as filed follow the family's texts to the ids `k.n`; that those ids have no heading yet is R01, not a departure.

## Source issues

- none

## For the human reviewers

- **Sequencing.** This package cites RestrictionSpacesOfStations and RestrictionSpacesOfStationsPartII in all 13 sections of Layers 1–2; both exist on the board only as filed text and triage, and neither is in `merge-order/ORDER.txt` (R01). Whether it may proceed before them is yours.
- **Licence.** Layers 1–2 restate, declaration by declaration and with all constants, definitions of `lean/OAI/NumberTheory` of openai/math (Apache-2.0; the copyright line of its appendix is not filled in, per the filed text). The wording is the roadmap's own; the reuse of structure is for you to read.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ef14615d913d5b73965e3bf9e137c1501a2f2087", "job": "RT-RestrictionSpacesOfStationsPartIII~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x66"} -->
