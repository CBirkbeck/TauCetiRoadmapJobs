# FIX-RT-ActivationOfProjectedProductsPartIV~1

Repair of red-team round 1: pass a (accepted; four small corrections and two notes) and pass b (needs changes; one finding, three small corrections and three notes). The one finding, RT-ActivationOfProjectedProductsPartIV~1b/F01, is repaired by a new section 1.19. The small corrections are applied, except the one both passes raise about ActivationOfProjectedProductsPartII §4.14 on the Needs lines. Its own precondition does not hold yet, so it waits (section below).

## RT-ActivationOfProjectedProductsPartIV~1b/F01 (P2) — applied differently

**Verified.** The finding holds:
- PressureLawsAndTaggedPacketsPartIII §1.2(a) (head of its open pull request) defines a test with "a word w on α over ℂ_p", for K a number field and v : K → ℂ_p.
- §1.3 there defines pools, implementing tapes and quotes at the same generality ("the library's set of row names over ℂ_p").
- 1.1(c) took f_i : α → ℂ_p. Sections 2.4–2.7 and 2.7(f) are stated over a normed field 𝔽. So, for 𝔽 ≠ ℂ_p, Full, Ask, Valid, Passes and endpoint had no definition.

The library is general:
- RC/Spectrum/Test.lean declares `ATest S L α`, `Meets` and `Valid` for a coefficient type L (line numbers of the worker's cached extractions of these OAI26lib files: Test.lean lines 89–135).
- RC/Virtual/Implement.lean and RC/Virtual/Quote.lean declare `Impl`, `implement`, `Impl.uniq`, `quote`, `Impl.quote` and `quote_lower` for `[NormedField L] [Field K] (v : K →+* L)` (Implement.lean lines 21–29, 57–70, 144–152; Quote.lean lines 21–53, 71–76).
- AX/Weave/Book.lean declares `full`, `ask`, `Full`, `Ask` for `[NormedField P]` (lines 25, 69–79).
- `earn_literal` is stated for `[NormedField P]` (Bank/Earn.lean lines 28–41).

So 2.7(f) keeps its generality, and the definitions are now supplied for it.

**Change.**
- 1.1(c): f_i : α → ℂ_p → f_i : α → 𝔽, with tests over 𝔽 (1.19(a)). The ℂ_p readouts of 1.1(d) are its case.
- New §1.19, "Tests, implementing tapes and quotes over a normed field", at the end of Layer 1. It says that it belongs to Layer 1 of PressureLawsAndTaggedPacketsPartIII, beside its §§1.2 and 1.3; that roadmap is still an open pull request, so the brief puts the text in a section of this roadmap. It contains:
  - definitions of tests, holding, Valid and Meets over 𝔽, implementing tapes on R(S, 𝔽), and quote_E;
  - Statement (a) existence of implementing tapes, also avoiding a finite set of names, all of them physical; (b) quotes are well defined at valid (c, ts); (c) E(c, empty tape) ≤ quote_E(c, ts); status T2 with library locators;
  - one Check (the empty multiset).
- 2.5: Passes and endpoint cite 1.19. In route (c), "(PressureLawsAndTaggedPacketsPartIII §1.3)" → 1.19(a) plus the library's Theater.enter, Theater.pay_pass, Impl.pass, Impl.mono and Impl.dup_le.
- Needs lines:
  - 1.1 adds §1.19.
  - 2.5: PressureLawsAndTaggedPacketsPartIII §§1.1, 1.2 and 1.3 → §1.19 + PressureLawsAndTaggedPacketsPartIII §1.1.
  - 2.6: PressureLawsAndTaggedPacketsPartIII §§1.2 and 1.3 → §1.19.
  - 2.7 and 2.8 add §1.19.
  - The Dependencies paragraphs of Layers 1 and 2 follow.
- 2.8 route (a) says that the quotes of 1.19 at ℂ_p are those of PressureLawsAndTaggedPacketsPartIII §1.3.
- Conventions, the Numbering table (row "— | 1.19"), the Summary guide, the Layer 1 intro and Examples, Scope and ownership, the contracts for PressureLawsAndTaggedPacketsPartIII §§1.1–1.3 and the Suggested.lean docstring (the bank-inequality bullet) now name 1.19.

**Why "differently".** The review asked for "the three API facts of §1.3 … as stated there". 1.19 states only those that hold over every normed field: well-definedness and the lower bound. The upper bound (`quote_upper`) and "a held test is paid by its fee" (`quote_test`) need the library's extra hypothesis `Integral v` (Quote.lean lines 60 and 78). The fee clause also needs the profiles N_P of a pool, and the roadmap uses both only at ℂ_p (2.8, through PressureLawsAndTaggedPacketsPartIII §1.3). The review's instance, a normed field of characteristic p, is now covered: Full, Ask, Valid, Passes and endpoint are defined there, and 2.7(f) is the statement `earn_literal` proves.

**Pattern.** Every place that used tests or quotes over 𝔽 now cites 1.19:
- 1.1(c), 2.5 (Passes, endpoint, route (c)) and 2.6–2.7 through their Needs.
- 2.8 at ℂ_p keeps PressureLawsAndTaggedPacketsPartIII §1.3.
- 4.15 and 4.17 work at ℂ_p with a number field and keep PressureLawsAndTaggedPacketsPartIII §1.2.

## RT-ActivationOfProjectedProductsPartIV~1a/C01, RT-ActivationOfProjectedProductsPartIV~1b/C03 (small correction) — disputed for now: the condition the correction itself names does not hold

Both passes ask to put "ActivationOfProjectedProductsPartII §4.14" on the Needs lines of 3.9, 3.10, 3.11, 3.13 and 4.14 and to drop the Conventions bullet "Needs lines and Dependencies". Both make it conditional: 1a "once ActivationOfProjectedProductsPartII has a folder the section check can read", 1b "when the package is ported, and that roadmap has a folder the tools read". That has not happened: ActivationOfProjectedProductsPartII is only a design package on the board, not on main and not in an open pull request.

I tested it on a scratch copy with the citation added to the Needs line of 3.9. The section check then reports `UNRESOLVED: …README.md:355: ActivationOfProjectedProductsPartII §4.14: no roadmap has that name` and `1 finding(s)`, which blocks. The citations therefore stay, signed, in the Dependencies paragraphs and the contracts, as the package placed them. Nothing changed.

## Small corrections and notes applied (no dispute)

- **1a/C02:** Check of 1.2: "differs from (x₁ + x₂)² at x = (1, 1)" → "… at x = (1, 1) in A = ℤ".
- **1a/C03 = 1b/C02:** Check of 3.10. The parenthesis "(its Λ-mass is infinite)" is replaced by the reason. A cell not containing 0 avoids a neighbourhood of 0, as a bullet of PressureLawsAndTaggedPackets §1.1 states. The infinite mass stays as a remark: Mom, a cell, has infinite mass too.
- **1a/C04 + 1b/N01:** the Suggested.lean docstring and the Conventions bullet "Formal statements" now say that no headline is statable at the pins. They describe the one theorem as a step of the shine theorem, not a headline; "the one deep step" is gone. The declaration is unchanged.
- **1b/C01:** in 4.14(c), band, area and depth are defined for B good at some beat (3.13(c)). 4.14(d) now has the hypothesis "B good at some beat b", and its fit clause is for the desk with windows area(d, i) and threshold 2b, which is desk(d) when b = log 2/8. The route records that no beat clause enters the proof of Ready. The fit uses h_k ≤ 2b. The route of 4.17(f) now cites 4.14(d) for Ready and for the fit at threshold 2b.
- **1a/N01 + 1b/N02:** "the planned SimultaneousArithmeticRealizationPartV" (twice) and "the planned ActivationOfProjectedProducts" (the "Words with other meanings" bullet and the family bullet). Each has only filed.md (target.md for Part I) under packages/, and no README there, on main or in an open pull request.
- **1a/N02:** the Check of 2.8 "Trivial engines make no pool" now cites PressureLawsAndTaggedPacketsPartIII §1.3, Checks, for the pool half. It keeps the new clause: +∞ satisfies both hydro laws.
- **1b/N03:** the merge-order placement of ActivationOfProjectedProductsPartV is the board's to set. No edit.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.19(a) existence, avoiding D | ts = ∅; D = ∅; D = every name used so far | ∅: the empty tape (Impl.zero), no variables, avoids every D. Physical names are a copy of ℕ, so a finite D leaves infinitely many. | true | none |
| 1.19(b) uniqueness | ts = ∅ at a valid c; c invalid | Impl v 0 p forces p = 0 (zero, or add of two empty multisets: 0 + 0), so quote_E(c, ∅) = E(c, empty tape). Invalid c: no claim (Impl.uniq asks Valid). | true; validity needed | none |
| 1.19(c) lower bound | E ≡ −∞; E ≡ +∞; ts = ∅ | −∞ ≤ −∞; +∞ ≤ +∞; equality at ∅ | true | none |
| 1.19 Check (empty multiset) | wrong variant: a fixed preparation tape w₀ added to every implementation | variant gives quote(c, ∅) = E(c, w₀), which differs from E(c, empty) = C_v(c) for an engine with E(c, w₀) > E(c, 0), against base | separates | added |
| 1.1(c) over 𝔽 | 𝔽 = ℝ; I = ∅; 𝔽 of characteristic p | ℝ: the definitions make sense (signal models over ℝ are 0, PressureLawsAndTaggedPacketsPartIII §1.1 Checks, but validity is only about holding). I = ∅: Full = ∅ and song_j is the word 0, a constant leaf every c holds, so both validity claims hold. | true | generalised |
| 4.14(d) at beat b | b = log 2/8; b = log 3/18 ≈ 0.061034; b = 10 | log 2/8: the area desk with threshold 2b = log 2/4 is desk(d) (filed case). Smaller b: h_k ≤ 2b < 2·beat, so the area desk with threshold 2b fits. b = 10: threshold 20 > 0 and h_k ≤ 20 fit. Ready uses only range, validity, cover and margin: 1 + q ≤ s(1 − q), s(1 + q) ≤ 2 at q = 10⁻⁶, s ∈ (1 + 10q, 2 − 10q + 2qδ). | true | widened |
| 4.17(f) route: fit of desk_p(d) | p = 3, b = log 3/18 | closure points of D(s) lie in slab(band i) ∩ cone(color i) ⊆ area(d, i) ⊆ area_p(d, i), with tags mark(i); h_k ≤ 2b = 0.122068 = threshold | true | cited 4.14(d) |
| 3.10 Check, {p_∗ > 0} | ι = ∅ | (ε) ∈ {p_∗ > 0} for every ε > 0, so it meets every neighbourhood of 0; Λ = ∫₀^∞ dr/r² = ∞; Λ(Mom ∖ {0}) = 2·∫₀^∞ dr/r² = ∞ | true | reason fixed |
| 1.2 Check | A = ℤ; A = ℤ/2 | 1² + 1² = 2 against (1 + 1)² = 4 in ℤ; 0 = 0 in ℤ/2 | true in ℤ | ring named |
| 2.8 Check | engine ≡ +∞ | blank: ∞ = ∞; earn: ∞ + real ≤ ∞; not real at the empty tape | true | citation |
| `exists_one_le_linearMap_of_isCompact_lexPos` | unchanged; `#check @` | `∀ (n : ℕ) {K : Set (Fin n → ℝ)}, IsCompact K → (∀ x ∈ K, toLex 0 < toLex x) → ∃ f, ∀ x ∈ K, 1 ≤ f x` | as 3.12(c) | docstring only |

## Citations added by the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.19 | PressureLawsAndTaggedPackets §1.1 | yes | yes | frames, cells (windows lie in slabs) |
| 1.19 | PressureLawsAndTaggedPacketsPartII §1.2 | yes | yes | holding of f : α → B for any set B |
| 1.19 | PressureLawsAndTaggedPacketsPartII §1.5 | yes | yes | engines over a set of rows at v : K → L, L any normed field; tapes; law mono_tap |
| 1.19 | PressureLawsAndTaggedPacketsPartIII §1.1 | yes | yes | words on α over every normed field L |
| 1.19 | PressureLawsAndTaggedPacketsPartIII §§1.2 and 1.3 | yes | yes, at ℂ_p | the definitions read over 𝔽; agreement at ℂ_p |
| 1.19 | ActivationOfProjectedProductsPartIII §3.15 | yes | yes | R(S, L) for any normed L (its Conventions, used in §3.15) |
| 3.10 Check | PressureLawsAndTaggedPackets §1.1 | yes | yes | a bullet of §1.1: a cell not containing 0 lies in {⟨x, ·⟩ < c} with x ≠ 0 and c < 0 |
| 2.8 Check | PressureLawsAndTaggedPacketsPartIII §1.3 | yes | yes | Check "Trivial engines make no pool" |

## Checks

- **Elaboration.** `lake env lean packages/ActivationOfProjectedProductsPartIV/Suggested.lean` from the content checkout gives the single expected warning, `declaration uses 'sorry'` (line 67). No error.
- **`#check`.** `#check @exists_one_le_linearMap_of_isCompact_lexPos` on a scratch copy gives the type in the table above. It matches 3.12(c), no binder was lost, and nothing changed.
- **Dependency check.** `depcheck: 132 roadmaps, 633 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- **Section check.** `sections: 0 finding(s) against eb438f84defd (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. Citations of roadmaps not on main were read at the heads of ActivationOfProjectedProductsPartIII (#8480), PressureLawsAndTaggedPackets (#7656), PressureLawsAndTaggedPacketsPartII (#8410), PressureLawsAndTaggedPacketsPartIII (#8415), PressureLawsAndTaggedPacketsPartV (#8425), ArithmeticTensorProductFormulaPartII (#7877), PressureLawsAndTaggedPacketsPartIV (#8422) and ArithmeticTensorProductFormulaPartX (#8408).
- **`roadmaps resolve`.** One lead: ActivationOfProjectedProductsPartII §4.14, a board design package, as before. No Lean name was found nowhere.
- **Gate failures listed in the brief.** One, `residue=1`. In the route of 1.19, step (a), the phrase "outside the names used so far" now reads "outside the names of the probes prepared for the earlier tests". The mathematics is the same, and nothing else changed.

## For the maintainer

- **Where 1.19 belongs.** Section 1.19 belongs in Layer 1 of PressureLawsAndTaggedPacketsPartIII. When that roadmap is on main, a revision may move the statement there as a supplier addition and cite it.
- **Ownership.** Against open work, I checked the open roadmaps (`roadmaps grep 'implementing tape'`) and the board packages. Only PressureLawsAndTaggedPacketsPartIII states these objects, and only over ℂ_p.
- **Consumers.** No section id changed. ActivationOfProjectedProductsPartV cites 1.1(d), 2.8(b), 3.9–3.13, 4.14(a)–(c), 4.16 and 4.17. Those clauses keep their meaning: 4.14(c) and (d) now also cover beacons at other beats, and good beacons are the case b = log 2/8. 1.1(d) is unchanged, at ℂ_p.
- **Sources.** `sources.toml`: OAI26lib's `cited_for` gains "1.19", and its locator names RankCircuits/Spectrum/Test.lean. I read that file from the cache at commit 25d68c0, with the other files of the same key. No new key and no missing text.
- **Plan and additions.** `design/plan.json` and `additions.json` are unchanged: no gaps, no additions.

## Filed text

| Filed section | Here | Carried |
| --- | --- | --- |
| Statement and topic (Scope, Notation, Owned elsewhere) | Conventions | Reworded: "the planned" before ActivationOfProjectedProducts and SimultaneousArithmeticRealizationPartV; tests and quotes over 𝔽 attributed to 1.19 (RT~1b/F01). |
| §1 Stencils, desks, Full and Ask, the bank class | 1.1 | corrected: RT-ActivationOfProjectedProductsPartIV~1b/F01. Filed (c): "For f_i : α → ℂ_p: Full(L, f) is the multiset of the tests … (PL III §2(a))". Now: for a normed field 𝔽 and f_i : α → 𝔽, tests over 𝔽 (1.19(a); for 𝔽 = ℂ_p those of PressureLawsAndTaggedPacketsPartIII §1.2(a)). The filed form is the case 𝔽 = ℂ_p; (d) is unchanged. |
| §2 Chords and products that miss a window | 1.2 | reworded (a Check names the ring ℤ, 1a/C02) |
| §5 Dials and amplification | 2.5 | corrected: RT-ActivationOfProjectedProductsPartIV~1b/F01. The filed citations "(PL III §2(a))" for Meets in Passes and "(PL III §3, Route (2))" for quote_E and in route (c), with Needs "PL III §§2(a), 3", cover only ℂ_p. They now cite 1.19, which reads those definitions over 𝔽, and route (c) names the library's steps. Statement unchanged. |
| §6 Reels, tunes and rigs | 2.6 | reworded: Needs line cites 1.19 in place of PressureLawsAndTaggedPacketsPartIII §§1.2 and 1.3 (the filed Needs did not cite them) |
| §7 Tickets and the bank inequality at one engine | 2.7 | reworded: Needs line adds 1.19; statement and status as filed |
| §8 Banks from scenes | 2.8 | reworded: Needs line adds 1.19; route (a) identifies the quotes; a Check cites the supplier's Check (1a/N02) |
| §10 Momentum cells and boxes | 3.10 | reworded: the reason in a Check (1a/C03, 1b/C02) |
| §14 Halos, first moments, coasts and the desk of a beacon | 4.14 | Reworded and extended (1b/C01): band, area and Ready are defined, and the first clause of (d) is proved, for B good at some beat. The fit clause is for the area desk with threshold 2b. The filed (c) and (d) "for B good … J fits desk(d)" are kept as the case b = log 2/8, stated in (d). |
| §17 The radar theorem | 4.17 | reworded: route of (f) cites 4.14(d) (1b/C01); statement unchanged |

## Beyond the filed text

- Section 1.19: tests, Valid, Meets, implementing tapes and quotes over a normed field, with Statement (a)–(c) and one Check (RT~1b/F01).
- 4.14(c) and (d) at every beat, with the fit clause at threshold 2b (1b/C01).
- The Numbering-table row for 1.19, and the Scope sentence saying where 1.19 belongs.

## Doubts about the filed text

None new.
- The filed §§4–7 already state the bank inequality over a normed field while the filed §1(c) defines its readouts over ℂ_p; F01 is that mismatch, now settled.
- The upper bound on quotes and the fee of a held test are not stated over a general normed field: the library proves them only under `Integral v`, and the roadmap uses them only at ℂ_p.

## Untrusted text

Nothing I read asked me to run commands, change files, contact services or change how I work. I read the two reviews, the filed text, the supplier READMEs at their heads and the cached OAI26lib extractions.
