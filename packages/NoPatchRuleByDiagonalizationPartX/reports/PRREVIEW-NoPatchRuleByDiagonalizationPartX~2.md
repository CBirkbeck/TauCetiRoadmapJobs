# Review of NoPatchRuleByDiagonalizationPartX (pull request #8417 at 07ebf0a)
**Verdict:** accepted

**Summary.** Accepted: no finding. The one finding of the previous review is repaired (the five citations of NoPatchRuleByDiagonalizationPartIX now carry their section signs and are read as supplier edges), and the whole roadmap was reviewed again: the worked instance of the factorisation was recomputed by brute force in both readings, every Locator declaration was found in the library at commit 25d68c0 with the statement as written, every cited section was read at its open head or on main, and `Suggested.lean` elaborates with `sorry` as its only warning. There is one small correction, about two generated blocks of the description, and no format note. Scope is settled by the maintainers' decision 1; one licence fact is recorded for the human reviewers.

## C01 — The description's generated `depends-on` and `merge-order` blocks do not yet know the pull request of NoPatchRuleByDiagonalizationPartIX, which the prose beside them names

The prose of the description says that #8418 (NoPatchRuleByDiagonalizationPartIX) must merge first, and the README cites its §§1.3, 3.3, 4.1, 4.2 and 11.1 as a supplier. The `depends-on` block still reads "NoPatchRuleByDiagonalizationPartIX (no pull request yet)", and the chain of the `merge-order` block ends at #8013 (NoPatchRuleByDiagonalizationPartVI) without #8418. A reader who goes by the blocks would merge this roadmap before the supplier of five of its citations. Both blocks would be written again from the README as it now stands, where the section signs make the five edges visible.

## Verified sound

| statement | instances tried | roadmap's value | computed / source value | result | change |
| --- | --- | --- | --- | --- | --- |
| 1.1 sorted packet lists | C = {0,1,2}, b = 0, 1; n = 0; zero amount; equal coordinates | 1, 6, 12, 8 (27); 125 = 5³ | C(3,n)·2ⁿ = 1, 6, 12, 8; C(3,n)·4ⁿ = 1, 12, 48, 64, sum 125 | holds | none |
| 1.1 locator | Sparse.summary, Sorted, read, load_eq, unique, exists_sorted | (a)–(c), (c) for finite C | `exists_sorted [Finite C]`, load q = n, natAbs ≤ 2^b; `unique` at one length | as written | none |
| 1.2 public sums | two rows (1 at c, e = −1); cancelling pair; offsets from one processor | load 4; load 1; clauses cap, D, 0 | π = (2, 2, −2, 2); π = (0, 2, 0, 0); `admits_iff` has exactly the four clauses | holds | none |
| 1.2 bounds | k = B(10^200), #μ ≤ b₀ | load ≤ P, entries ≤ 2^(a₀) | b₀k + 3 < B(10^960); 10^950·T + 10^200·T + B(10^200) ≤ 3B(10^200) < B(10^220) | holds | none |
| 1.3(d) (headline), computed instance | four inputs, dyadic and modulo 3 | −5/2, −5/4, 1/4, −1/2; −2, −1, −1, −1 | brute force, both sides: the same eight values; largest grouped load 8 | holds | none |
| 1.3 variants of the instance | Q = 7; offsets from both processors | −2, 5/4 (mod 3: −1, 0); −47/8, −69/16, −1, −3/2 | right side recomputed: −2, −5/4, 5/4, −1/2; mod 3 −1, −1, 0, −1; −47/8, −69/16, −1, −3/2 | holds | none |
| 1.3(f) injective numberings | c and count numbered alike; r, r′ numbered alike | 2 against 1; 6 against 7 | valid: ∅, {r}; six multisets, factors 2 and 3; two tapes for {r, r′} give 4 | holds; injectivity needed | none |
| 1.3(e) count | exponents | Q·(…) < Ω | ≤ 3N·B(peak − gap + 10^226) < N·B(z₀) since 3 < B(gap/2 − 10^226) | holds | none |
| 1.3 packet presentation | Part IV §§2.1, 2.2, 3.4 | length (B(10^200) + 4) + (a₀ + 2); cost B(10^225) | sum 2 + len + 2, option 1 + 1; 3·1 + 1 = 4; 3(k + 4) + 5; 7a₀ + 37; product +1 | holds | none |
| 2.1 slabs | Part IV §6.4; `Starter.slabs` | size B(10^1400), width B(10000) | (3B(10^1100))⁴ = 81·B(4·10^1100) < B(10^1400); B(1000) + 10; source bounds identical | holds | none |
| 2.1(b) | Q·t₀ | ≤ Ω | 3N·B(peak − gap + 10^230) < N·B(peak − gap/2) | holds | none |
| 2.2 stage | empty profile; budget of (c); one triple | bundle(∅) = 1; 1/4; (10^1400, z₀, 10000) | κ(0, 0) = 1; Ω + 2 ≤ Ω·B(1), err(2) = 1/4; `obtain_stage` uses that triple only | holds | none |
| 3.1(b) tokens | n = 1, t₀ = 2, all 16 inputs | only x = bits(j) passes; slotless x passes | 1 of 16 passes; without the slot, (0,0;1,1) and two more pass | holds | none |
| 3.1 lemma on socket charges, (d) | `socketCharge_le_iff`; `decode` | balance iff charges ≤ 0; decoding | count(κ) − count(κ̄) ≤ 0 at κ and κ̄; `decode` returns j, v with emit j v = m | as written | none |
| 3.2 output soup | empty multiset; cap; `output` | valid iff valid for A and l ≥ 0; cap Ω·B(1) | offsets −Q, −l(δ) against 0; z₀ + 1 ≤ 10^1000 − 10^899; source thresholds 0, 0, 1, 0 | holds | none |
| 3.3 fastness (outline) | exponent Checks | tiles ≤ 2^(B(20000)); cost B(21000); socket cost 8 | 10^960·T + B(10100) < B(20000); 3(B(20000) + 3) < B(21000); Part IX §4.2 at k = 1 gives 8 | holds | none |
| 3.4 phase B (headline) | caps; probe B := A; `simp` | factor B(10^20 + 5·10^899 − 1) | (peak + 10^20) − (z₀ + 1); probes leave the goal unsolved | holds; not padding | none |
| `value_eq_sum_profiles` (headline) | soup with no row; `rfl`, `simp` | 1.3(f) | both sides [∅ valid]; probe fails with both finite sums left | same as README | none |
| `phaseB_of_compressionClause`, `phaseB_of_compressionProperty` | elaborated types; z₀ in ℕ | 3.4(b), 3.4(a) | binders as README; 10^1000 − 5·10^899 > 0; 100 ≤ 10000 | same | none |
| 4.1 patch rule fails | eleven rows; `no_patch`; m = 1 | each statement proved in its section | seven class terms, then I2, I1, I3, I4; all eleven sections exist with those subjects | holds | none |
| 4.2 crossing rule fails | D = 1; A = 0; route | C = 1; empty family | 2^w products of the two one-bit terms; z = indicator; Part VI §5.4(b) with 4.1(b) | holds | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | NoPatchRuleByDiagonalizationPartIV §4.6 | #7992 | yes | loads |
| 1.2 | ArithmeticTensorPricesPartII §8.1 | #6991 | yes | validity, smallness, fastness |
| 1.2 | NoPatchRuleByDiagonalization §§1.3 and 1.4 | #7807 | yes | scales; presentations, emissions |
| 1.2 | NoPatchRuleByDiagonalizationPartIV §4.6 | #7992 | yes | #μ·k, #μ·k·2^k, #μ·2^k; loads add |
| 1.3 | NoPatchRuleByDiagonalization §§1.1 and 3.1 | #7807 | yes | ω_φ; values |
| 1.3 | ArithmeticTensorPricesPartII §8.1 | #6991 | yes | soups |
| 1.3 | NoPatchRuleByDiagonalizationPartIV §§1.1, 2.1, 2.2, 3.4 and 3.5 | #7992 | yes | weakening, lengths, costs, order of codes |
| 1.3 | NoPatchRuleByDiagonalizationPartV §§6.1, 6.2 and 6.3 | #8014 | yes | tapes; (i), (iii), (iv); (#K·e·#Q + 1)^t |
| 2.1 | NoPatchRuleByDiagonalization §§1.4 and 3.4 | #7807 | yes | slabs within size and width |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §§1.3, 1.4, 2.1, 2.2, 2.3, 3.3, 3.5, 4.2, 4.3, 4.5, 6.4, 7.4 and 8.2 | #7992 | yes | slab theorem (b + k + 6)⁴, w + 10 |
| 2.2 | NoPatchRuleByDiagonalization §§1.2 and 3.4 | #7807 | yes | (b)(ii); compressions, CP_φ, gate accepts (0, 0) |
| 3.1 | NoPatchRuleByDiagonalization §§2.1, 3.3 and 3.4 | #7807 | yes | panels; balance; configurations |
| 3.1 | NoPatchRuleByDiagonalizationPartV §6.2 | #8014 | yes | faithful emissions |
| 3.1 | NoPatchRuleByDiagonalizationPartVII §§1.1 and 1.3 | #8160 | yes | realisations are panels; unique x |
| 3.1 | NoPatchRuleByDiagonalizationPartIX §4.1 | #8418 | yes | balance as inequalities, any set of keys |
| 3.2 | ArithmeticTensorPricesPartII §8.1 | #6991 | yes | soup axioms |
| 3.2 | NoPatchRuleByDiagonalization §§3.1 and 3.4 | #7807 | yes | values; bounds of a compression |
| 3.2 | NoPatchRuleByDiagonalizationPartV §6.2 | #8014 | yes | (i), (iii) |
| 3.3 | ArithmeticTensorPricesPartII §8.1 | #6991 | yes | fastness |
| 3.3 | NoPatchRuleByDiagonalization §§1.4 and 3.4 | #7807 | yes | record bound 2^(B(t + 100)) |
| 3.3 | NoPatchRuleByDiagonalizationPartIV §§1.8, 2.1, 2.2, 2.3, 3.3, 3.4, 4.1, 4.2, 4.3, 4.5, 4.6, 7.4 and 8.2 | #7992 | yes | calculus of the outline |
| 3.3 | NoPatchRuleByDiagonalizationPartIX §4.2 | #8418 | yes | cost 8k for k ≥ 1 |
| 3.4 | NoPatchRuleByDiagonalization §§1.2, 3.1, 3.4, 4.2 and 4.3 | #7807 | yes | PB_φ, (I4_φ) |
| 4.1 | NoPatchRuleByDiagonalization §§1.1, 1.2, 1.3, 3.2, 4.1, 4.2, 4.3, 5.1 and 5.2 | #7807 | yes | classes, inputs, diagonal, §5.1(b) |
| 4.1 | NoPatchRuleByDiagonalizationPartII §§3.2 and 4.3 | #7944 | yes | (OL), (SR) |
| 4.1 | NoPatchRuleByDiagonalizationPartIII §§2.4, 3.4 and 7.4 | #8230 | yes | (NS), (PC), (CS) |
| 4.1 | NoPatchRuleByDiagonalizationPartV §8.1 | #8014 | yes | HD_φ in every reading |
| 4.1 | NoPatchRuleByDiagonalizationPartVIII §13.1 | #8049 | yes | (I2_φ) given four classes |
| 4.1 | NoPatchRuleByDiagonalizationPartIX §§1.3, 3.3 and 11.1 | #8418 | yes | (GA), (MS), (I3_φ) |
| 4.2 | NoPatchRuleByDiagonalizationPartVI §§1.1 and 5.4 | #8013 | yes | CR, (a); (b) CR ⇒ PR dyadic |
| 4.2 | ArithmeticTensorPrices §5.1 | main | yes | two-error rule |
| 4.2 | ArithmeticTensorPricesPartII §8.1 | #6991 | yes | the statement closed |

- Earlier findings: R01 repaired ("NoPatchRuleByDiagonalizationPartIX §4.1", "§4.2", "§§1.3, 3.3 and 11.1" on the *Needs:* lines of 3.1, 3.3, 4.1 and in both Dependencies paragraphs). C01 repaired in the prose ("and #8418 (NoPatchRuleByDiagonalizationPartIX), whose §§4.1 and 4.2 …"); the generated blocks are this round's C01. C02 is withdrawn: at its open head the Checks of NoPatchRuleByDiagonalizationPartVI §1.1 state both that the clause D = 1 holds with C = 1 and that precision A = 0 is met by the empty family, so the citation in the Check of 4.2 holds.
- Source locators: 217 declaration names of the 11 Locator lines and the table of 4.1 were found in 28 cached files of OAI26lib at 25d68c0; the statements of exists_sorted, admits_iff, valid_iff, public_bounds, grouped_bound, val_eq, profile_card, slabs, obtain_stage, bundle_near, value_near, bounds, bundle_eq, tokens_iff, decode, output, small, value_eq, fast, stepFlavor, socketCharge_le_iff, emits_socketCharge, no_patch, diagonal_impossible, NoCrossing.assemblyStep, noCrossing, NoCrossing.assembled, hwAssembled and impossible were read and agree.
- Library declarations opened at the pin: `Finset.sort`, `Finset.sortedLT_sort`, `Fintype.orderIsoFinOfCardEq` (Mathlib/Data/Finset/Sort.lean), `StrictMono.orderIsoOfSurjective` (Mathlib/Order/Hom/Set.lean), `Multiset.filterMap` (Mathlib/Data/Multiset/Filter.lean). The pinned Tau Ceti has no soup, phase or compression object.
- Cross-roadmap citations: 58 section ids in 12 roadmaps resolved at the open heads #7807, #7944, #8230, #7992, #8014, #8013, #8160, #8049, #8418, #6991, #7654 and on main (ArithmeticTensorPrices §5.1); the statements of 50 of them were read against the use, the others (the class sections of Parts II and III, Part V §8.1) by their headings and the table of 4.1.
- Restated definitions: 40 declarations shared with NoPatchRuleByDiagonalization's file and 52 shared with Part IX's agree up to bound-variable names; `CompressionProperty` unfolds to Part IX's and Part VIII's form through `CompressionClause`; Part VIII's kit carries the heat that this file omits, as the README says.
- Elaboration and probes: `lake env lean` on `Suggested.lean` gives two `sorry` warnings and nothing else; `#check @` on the three theorems and on `Soup.factor`, `Soup.IsExecution`, `CompressionClause` shows every binder; `rfl`, `simp`, `infer_instance`, `aesop` and B := A close neither sorried theorem.
- Automatic checks: all passed at this head. Reruns: `depcheck: 107 roadmaps, 490 edges, 0 problem(s)`; `sections: 0 finding(s)` (CYCLE, UNRESOLVED, HELD, NO-NEEDS and UNSECTIONED), the citations of roadmaps not on main read against the heads of their open pull requests, Part IX at #8418 among them. No change outside the folder; `metadata.toml` has `topic = "math.CO"` and `core = true`.
- Filed text: 11 sections compared; departures: none. Section numbers of other parts follow those texts to the ids they have now (Part II §3(d) is §3.2(b), Part VI §14(b) is §5.4(b), PlanarPricesInPositiveCharacteristic §1(b) is §2.4); statuses T1 and T2 are carried as "in full" and "an outline" section by section.

Overlap check: read NoPatchRuleByDiagonalizationPartIX, NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartV, NoPatchRuleByDiagonalizationPartIV and NoPatchRuleByDiagonalizationPartVIII (no roadmap on main is in the vocabulary list). Shared objects and owners: (I4_φ) is named by NoPatchRuleByDiagonalization §4.3 and proved here in 3.4(a), ArithmeticTensorPricesPartII §8.1(e) and PlanarPricesInPositiveCharacteristic §2.4 (e_m) stating its instances with locators and being cited; the failure of the patch rule is owned by NoPatchRuleByDiagonalization §5.2 and cited; socket charges and their emission by Part IX §§4.1 and 4.2; tapes, faithful emissions and capsules by Part V §§6.1–6.3; the bit calculus by Part IV; stage, tile, quota and packet are homonyms of Part V's and Part VIII's notions, recorded in the Conventions. Part IX's README names this part as the consumer of its §§1.3, 3.3 and 11.1 and leaves phase B to it. Nothing is owned twice.

Downstream use: (I4_φ), CP_φ ⇒ PB_φ in every reading, 6 clauses: φ → NoPatchRuleByDiagonalization §1.1 (`Reading`); CP_φ → its §3.4 (`CompressionProperty`, `HasCompression`); PB_φ → its §4.2 (`PhaseB`); soups, smallness, fastness → ArithmeticTensorPricesPartII §8.1; nearness → its §1.2; the route → 2.2(e), 3.2(a), (e), 3.3 with Part IV §6.4, Part V §6.2, Part VII §1.3, Part IX §§4.1, 4.2.

Downstream use: PR_φ fails in every reading, 7 clauses: PR_φ → NoPatchRuleByDiagonalization §3.2; HD_φ → Part V §8.1; PR ⇒ CP → Part VIII §13.1 with Part II §§3.2, 4.3 and Part III §§2.4, 3.4, 7.4; CP ⇒ PA → Part IX §11.1 with its §§1.3, 3.3; CP ⇒ PB → 3.4(a); the diagonal → NoPatchRuleByDiagonalization §5.1; large scales → its §1.3. Stated in Lean by that roadmap (`not_patchRule`), as the module docstring says.

Downstream use: CR fails, 4 clauses: CR → Part VI §1.1; CR ⇒ PR dyadic → Part VI §5.4(b); ¬PR dyadic → 4.1(b); the two-error corollary → Part VI §1.1(a) with ArithmeticTensorPrices §5.1. Its Lean form is ArithmeticTensorPricesPartII's `not_crossingRule`, as the module docstring says.

Source independence: 17 passages compared with 1 source (the 11 sampled statements at their locators; the headers of PhaseBProfile, PhaseBRows and PhaseBOutput against the openings of Layers 1 and 3; the `output` and `decode` docstrings against 3.2 and the route of 3.1(d); the `PhaseB` docstring of SoupFast against the Lean docstring), none shared; largest share OAI26lib, 11 of 11 Locator lines; contents compared with OAI26lib's files and their section comments: independent. The needs chain 1.3 ← 1.1, 1.2; 2.1 ← 1.3; 2.2 ← 2.1; 3.1 ← 2.2; 3.2 ← 3.1; 3.3 ← 3.2; 3.4 ← 3.3; 4.1 ← 3.4; 4.2 ← 4.1 forces the order, and the layers cut the files differently (Layer 2 is the end of PhaseBProfile with PhaseBSlabs, Layer 3 is PhaseBRows with PhaseBOutput, 1.3 merges three of the file's sections).

Research link: 3.4 proves the last input (I4_φ) of the diagonal argument and Layer 4 closes the failure of the patch rule (OAI26lib, FF/NoPatch.lean, `no_patch`) and of the crossing rule (D/Final.lean). The README says these serve the divisor-class and Ш statements of DivisorClassesOnSurfacesOverFiniteFields and the roadmaps on elliptic L-functions. Rests on the README and on OAI26lib (OpenAI, 2026).

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): every headline (phase B, the factorisation, the failures of the patch and crossing rules) is carried by OAI26lib (openai/math, commit 25d68c0, unrefereed). This meets the tests of published mathematics, personal mathematics, and importance and fit. The field is mathematics (combinatorics of port maps and Boolean circuits), and no cited repository is the author's.

## Not verifiable

- Nothing: every sampled locator was read in the cached text of OAI26lib at commit 25d68c0, and every cited section at its open head or on main.

## Source issues

- none

## For the human reviewers

- Licence: `PhaseB`, `Soup.SmallA`, `Soup.SmallB`, `Soup.FastA` and `Soup.FastB` in `TauCetiRoadmap/NoPatchRuleByDiagonalizationPartX/Suggested.lean` agree in name and statement with openai/math, lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal/SoupFast.lean and Soup.lean; the README records the repository as Apache-2.0.
