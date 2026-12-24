# Review of NoPatchRuleByDiagonalizationPartX (pull request #8417 at d482397)
**Verdict:** needs changes

**Summary.** Changes are needed for one finding, about citation form rather than mathematics. The five citations of NoPatchRuleByDiagonalizationPartIX on the *Needs:* lines of 3.1, 3.3 and 4.1, and in the Dependencies of Layers 3 and 4, have no section sign, so the content repository's tools drop those supplier edges. The mathematics held up: the worked instance of the factorisation was recomputed in both readings, every sampled locator was found in the library and supports its statement, and `Suggested.lean` elaborates with `sorry` as its only warning. There are two small corrections (one sentence of the description, one Check's pointer) and no format notes. Scope is settled by the maintainers' decision 1, and one licence fact is recorded for the human reviewers.

## R01 (P2) — The citations of NoPatchRuleByDiagonalizationPartIX on the *Needs:* lines and in the Dependencies have no section sign, so the tools drop these five supplier edges

The project schedules work and builds the merge order from these lines. The README writes "NoPatchRuleByDiagonalizationPartIX 4.1" on the *Needs:* line of 3.1 (line 239), "NoPatchRuleByDiagonalizationPartIX 4.2" on that of 3.3 (line 304), and "NoPatchRuleByDiagonalizationPartIX 1.3; NoPatchRuleByDiagonalizationPartIX 3.3; NoPatchRuleByDiagonalizationPartIX 11.1" on that of 4.1 (line 384). The Dependencies paragraphs at lines 354 and 424 repeat the same form. The content repository's tools read an id that follows a roadmap's name with no sign as possibly this roadmap's own, and drop it when this roadmap has a section of that number. This roadmap has §§1.3, 3.3, 4.1 and 4.2. As a result, 3.1's use of the lemma on socket charges, 3.3's use of their emission, and 4.1's use of (GA), (MS) and (I3_φ) do not appear in the section graph.

I ran the section tooling on this README, and it reads none of the five as a citation of Part IX. On a copy with § added before each id, it reads all five against Part IX's open pull request (#8418) and resolves them with nothing unresolved. There, §1.3 is the class (GA), §3.3 the class (MS), §4.1 balance as inequalities, §4.2 the emission of socket charges at cost 8k, and §11.1 "compression implies phase A". Each states what this roadmap uses.

Fix: on the *Needs:* lines write `NoPatchRuleByDiagonalizationPartIX §4.1` (line 239), `NoPatchRuleByDiagonalizationPartIX §4.2` (line 304) and `NoPatchRuleByDiagonalizationPartIX §§1.3, 3.3 and 11.1` (line 384), and use the same form in the Dependencies paragraphs at lines 354 and 424.

## C01 — One sentence of the description calls every roadmap named in the README that is neither on main nor in the merge order a consumer, but NoPatchRuleByDiagonalizationPartIX is a supplier

The description's dependency paragraph says that "everything else named in the README is a consumer, not a prerequisite". The README cites Part IX as a supplier in 3.1, 3.3 and 4.1. It is not on main, the merge-order paragraph does not list it, and the dependency list says it has no pull request yet, although #8418 now carries it. The paragraph was written before Part IX had a pull request. Would add a sentence such as "NoPatchRuleByDiagonalizationPartIX (#8418), cited by 3.1, 3.3 and 4.1, also merges first". The generated lists should pick it up once the signs of R01 are in.

## C02 — The Check "Where the failure lies" of 4.2 credits NoPatchRuleByDiagonalizationPartVI §1.1's Checks with a fact they do not contain

Line 416 says that the clause D = 1 of CR holds with C = 1 and that the empty family works at A = 0, citing "NoPatchRuleByDiagonalizationPartVI §1.1, Checks". Those Checks are the one-bit identity, sides against diagonals, and precision zero. They support the second half only. The first half is true: it is the Check "D = 1 holds" of ArithmeticTensorPricesPartII §8.1 (the exact resolution of SpectralPointsOfPlacedTensors §9.1 has 2^w terms with entries 0 and ±1), which is stated for the two-error rule and reaches CR by NoPatchRuleByDiagonalizationPartVI §1.1(a). Would cite "ArithmeticTensorPricesPartII §8.1, Checks, with NoPatchRuleByDiagonalizationPartVI §1.1(a)" for D = 1, and keep the Part VI Checks for A = 0.

## Verified sound

| statement | instances tried | roadmap's value | computed / source value | result | change |
| --- | --- | --- | --- | --- | --- |
| 1.1 sorted packet lists | C = {0,1,2}, b = 0 and 1; zero amount; c₀ ≤ c₁ | 1, 6, 12, 8 lists (27 = 3³); 125 = 5³ | C(3,n)·2ⁿ = 1, 6, 12, 8; C(3,n)·4ⁿ sums to 125; ((c,0)) and () share summary 0 | holds | none |
| 1.1 locator | PhaseBProfile Sparse.* | summary, Sorted, read, load_eq, unique, exists_sorted ([Finite C]) | all present; `unique` for one length n; `exists_sorted` asks Finite C and natAbs ≤ 2^b | holds | none |
| 1.2 public sums | two rows (1 at c, e = −1); cancelling pair; e(μ) = −D−1 | load 4 = 1+3; load 1; refused | π = (2,2,−2,2); π = (0,2,0,0); −e = D+1 > D | holds | none |
| 1.2 bounds | k = B(10^200), #μ ≤ b₀ | load ≤ P; entries ≤ 2^(a₀) | b₀k+3 = B(10^950+10^200)+3 < B(10^960); log₂(b₀k2^k) ≤ 3B(10^200) < B(10^220) | holds | none |
| 1.3(d) factorisation, computed instance | x ∈ {00,01,10,11}, both readings | −5/2, −5/4, 1/4, −1/2; mod 3: −2, −1, −1, −1 | brute force of both sides: same eight values | holds | none |
| 1.3 failures of the instance | Q = 7; offsets at both processors | −2, 5/4 (mod 3: −1, 0); −47/8, −69/16, −1, −3/2 | brute force: same values; others unchanged | holds | none |
| 1.3(f) injective numberings | c and count numbered alike; r, r′ numbered alike | A = 2 vs 1; 6 vs 7 | valid multisets {∅,{r}}: 2; six multisets, factor 1+2+1 = 4 gives 7 | holds; hypotheses needed | none |
| 1.3(e) count | exponents | Q·(B(10^200)+B(10^225)+10^960T+1) < Ω | ≤ 3N·B(peak−gap+10^226) < N·B(z₀) as gap/2−10^226 ≥ 1, B(1) > 3 | holds | none |
| 1.3 packet presentation | PartIV §§2.1, 2.2, 3.4 | length (B(10^200)+4)+(a₀+2); cost ≤ B(10^225) | sum len 2+len+2; option 3·1+1 = 4; sum 3(k+4)+5; signed 7a₀+37 | holds | none |
| 2.1(a) slabs | PartIV §6.4; source `slabs` | size B(10^1400), width B(10000) | (P·t₀+B(10^1100)+6)^4 ≤ 81·B(4·10^1100) < B(10^1400); B(1000)+10; source Small(B(10^1400), B(10000)) | holds | none |
| 2.1(b) terminal bound | Q·t₀ | ≤ Ω | 3N·B(peak−gap+10^230) < N·B(peak−gap/2) | holds | none |
| 2.2 stage | empty profile; budget of (c) | bundle(∅) = 1; 1/4 | κ(0,0) = ω(0) = 1 (gate accepts (0,0), Part I §3.4 Check); k = Ω, l = 2 ≤ Ω·B(1) − Ω | holds | none |
| 2.2 locator | PhaseBSlabs Stage.* | obtain_stage at one triple | `obtain_stage` uses HasCompression at (10^1400, recutIndex, 10000) only | holds | none |
| 3.1(b) tokens | n = 1, t₀ = 2, bits swapped at position 0 | total 1 at (0,0,0); passes without slot | [x=0] − [bits=0] = 1 − 0; slotless totals 0 at all (b,z) | holds | none |
| 3.1(d) decoding | {r,r} in a one-record kit | not a configuration | two roots, a configuration needs exactly one (PartVII §1.1 Check) | holds | none |
| 3.1 lemma on socket charges | charge(κ) vs charge(κ̄) | ≤ 0 everywhere iff balanced | charge(κ̄) = −charge(κ); both ≤ 0 iff counts equal (PartIX §4.1, source socketCharge_le_iff) | holds | none |
| 3.2 output soup | empty multiset; two jobs of one key; cap | valid iff l ≥ 0; fails key condition; Ω·B(1) ≤ N·B(peak−gap/10) | offsets −Q, −l(δ) vs threshold 0; 2 roots > 1; z₀+1 ≤ 10^1000−10^899 | holds | none |
| 3.2 vs source | `output` of PhaseBOutput | charges, thresholds, exponent, cap | post, tax (∗ and δ), perKey threshold 1, perWorker 0, exponent mix(τ,1), cap volume·B(1) | same | none |
| 3.3 fastness (outline) | exponent Checks | tiles ≤ 2^(B(20000)); cost B(21000) | 10^960T+B(10100) < B(20000); 3(B(20000)+3) < B(21000); cap, D ≤ 2^(B(10^200)) | holds | none |
| 3.4 phase B (headline) | caps; probe B := A | factor B(10^20+5·10^899−1) | N·B(peak+10^20)/N·B(z₀+1); probe fails at SmallB (omega) | holds; not padding | none |
| `phaseB_of_compressionClause` | elaborated type; z₀ in ℕ | README 3.4(b) | 10^1000 − 5·10^899 > 0, no truncation; binders as README | same | none |
| `phaseB_of_compressionProperty` | proof; `PhaseB` | (I4_φ) | 100 ≤ 10000 by decide; `PhaseB` identical to Part I's file | holds | none |
| `value_eq_sum_profiles` (headline) | soup with no rows; non-injective numberings | 1.3(f) | both sides 1 or 0 under one condition (1.2(a)); 2 vs 1, 6 vs 7 | holds; `simp` probe fails | none |
| 4.1 patch rule fails | eleven table rows; m = 1 | each named statement proved in its part | PartII §§3.2(b), 4.3; PartIII §§2.4, 3.4(b), 7.4; PartIX §§1.3, 3.3, 11.1; PartV §8.1; PartVIII §13.1; 3.4(a); 1−1·1 = 0 | holds | R01 |
| 4.1 locator | FF/NoPatch.lean | 7 classes, then 4 inputs | `no_patch`: seven `assemblyStep`s, then the stepFlavors of I2, I1, I3, I4 | holds | none |
| 4.2 crossing rule fails | A = 0; D = 1; route | empty family; C = 1 | z = indicator gives 0 ≤ 1; 2^w terms of height 0 (ATPII §8.1 Check); PartVI §5.4(b) + 4.1(b) | holds | C02 |
| 4.2 locator | Final.lean | dyadic default | `NoCrossing.assemblyStep` lies outside the flavour section; `noCrossing` private in TensorHeight.lean | holds | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | NoPatchRuleByDiagonalizationPartIV §4.6 | #7992 | yes | loads |
| 1.2 | ArithmeticTensorPricesPartII §8.1 | #6991 | yes | validity, smallness, fastness |
| 1.2 | NoPatchRuleByDiagonalization §§1.3 and 1.4 | #7807 | yes | scales; presentations, emissions |
| 1.2 | NoPatchRuleByDiagonalizationPartIV §4.6 | #7992 | yes | #μ·k, #μ·k·2^k, #μ·2^k |
| 1.3 | NoPatchRuleByDiagonalization §§1.1 and 3.1 | #7807 | yes | ω_φ; values |
| 1.3 | ArithmeticTensorPricesPartII §8.1 | #6991 | yes | soups |
| 1.3 | NoPatchRuleByDiagonalizationPartIV §§1.1, 2.1, 2.2, 3.4 and 3.5 | #7992 | yes | weakening, lengths, costs 3k+1, 3(k+l)+5, 7n+37, order of codes |
| 1.3 | NoPatchRuleByDiagonalizationPartV §§6.1, 6.2 and 6.3 | #8014 | yes | tapes; faithful (i), (iii), (iv); capsule count |
| 2.1 | NoPatchRuleByDiagonalization §§1.4 and 3.4 | #7807 | yes | slabs within size and width |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §§1.3, 1.4, 2.1, 2.2, 2.3, 3.3, 3.5, 4.2, 4.3, 4.5, 6.4, 7.4 and 8.2 | #7992 | yes | slab theorem (b+k+6)^4, w+10; padding in 7.4 |
| 2.2 | NoPatchRuleByDiagonalization §§1.2 and 3.4 | #7807 | yes | (b)(ii); compression, CP_φ |
| 3.1 | NoPatchRuleByDiagonalization §§2.1, 3.3 and 3.4 | #7807 | yes | panels; balance; configurations |
| 3.1 | NoPatchRuleByDiagonalizationPartV §6.2 | #8014 | yes | faithful emissions |
| 3.1 | NoPatchRuleByDiagonalizationPartVII §§1.1 and 1.3 | #8160 | yes | realisations are panels; unique x |
| 3.1 | NoPatchRuleByDiagonalizationPartIX 4.1 | #8418 | yes | no § (R01) |
| 3.2 | ArithmeticTensorPricesPartII §8.1 | #6991 | yes | soup axioms |
| 3.2 | NoPatchRuleByDiagonalization §§3.1 and 3.4 | #7807 | yes | values; bounds of compression |
| 3.2 | NoPatchRuleByDiagonalizationPartV §6.2 | #8014 | yes | (i), (iii) |
| 3.3 | ArithmeticTensorPricesPartII §8.1 | #6991 | yes | fastness |
| 3.3 | NoPatchRuleByDiagonalization §§1.4 and 3.4 | #7807 | yes | record bound |
| 3.3 | NoPatchRuleByDiagonalizationPartIV §§1.8, 2.1, 2.2, 2.3, 3.3, 3.4, 4.1, 4.2, 4.3, 4.5, 4.6, 7.4 and 8.2 | #7992 | yes | calculus of the outline |
| 3.3 | NoPatchRuleByDiagonalizationPartIX 4.2 | #8418 | yes | cost 8k; no § (R01) |
| 3.4 | NoPatchRuleByDiagonalization §§1.2, 3.1, 3.4, 4.2 and 4.3 | #7807 | yes | PB_φ, (I4_φ) |
| 4.1 | NoPatchRuleByDiagonalization §§1.1, 1.2, 1.3, 3.2, 4.1, 4.2, 4.3, 5.1 and 5.2 | #7807 | yes | classes, inputs, diagonal, statement |
| 4.1 | NoPatchRuleByDiagonalizationPartII §§3.2 and 4.3 | #7944 | yes | (OL), (SR) |
| 4.1 | NoPatchRuleByDiagonalizationPartIII §§2.4, 3.4 and 7.4 | #8230 | yes | (NS), (PC), (CS) |
| 4.1 | NoPatchRuleByDiagonalizationPartV §8.1 | #8014 | yes | HD_φ every reading |
| 4.1 | NoPatchRuleByDiagonalizationPartVIII §13.1 | #8049 | yes | (I2_φ) given four classes |
| 4.1 | NoPatchRuleByDiagonalizationPartIX 1.3; 3.3; 11.1 | #8418 | yes | (GA), (MS), (I3_φ); no § (R01) |
| 4.2 | NoPatchRuleByDiagonalizationPartVI §§1.1 and 5.4 | #8013 | yes | CR, (a); (b) CR ⇒ PR dyadic |
| 4.2 | ArithmeticTensorPrices §5.1 | main | yes | two-error rule |
| 4.2 | ArithmeticTensorPricesPartII §8.1 | #6991 | yes | the statement closed |

- Source locators: the 11 Locator lines (about 200 declaration names) were checked in 18 cached files of OAI26lib at 25d68c0, among them PhaseBProfile, PhaseBSlabs, PhaseBRows, PhaseBOutput, SocketCharge, Jobs, Soup, SoupFast, GrammarKnit, Flavor, Final, PatchCrossing, PatchSpec, FF/NoPatch.lean, FF/Exact.lean, TensorHeight, PadicLogarithms/Theorems and HeckeWeil/T/Exact/Laws. Every name is present and every statement is as written.
- Library declarations opened at the pin: Mathlib/Data/Finset/Sort.lean (`Finset.sort`, `Finset.sortedLT_sort`, `Fintype.orderIsoFinOfCardEq`), Mathlib/Order/Hom/Set.lean (`StrictMono.orderIsoOfSurjective`) and Mathlib/Data/Multiset/Filter.lean (`Multiset.filterMap`). Tau Ceti has no soup, phase or compression object. The two same-name hits (`Balanced` and `Small`) are unrelated Mathlib notions.
- Cross-roadmap citations: about 75 ids in 12 roadmaps were resolved at the open heads (#7807, #7944, #8230, #7992, #8014, #8013, #8160, #8049, #8418, #6991, #7654) and on main (ArithmeticTensorPrices §5.1). The Lean names cited from other files (`not_patchRule`, `not_crossingRule`, `crossingRule_iff_twoErrorCrossingRule`) are present. Ownership against open pull requests was checked against the 106 listed checkouts and #8418.
- Restated definitions: the 41 declarations shared with NoPatchRuleByDiagonalization's file agree with it, up to a bound-variable name and two names reused across namespaces. `IsPanel`, `IsConfiguration` and `Assembles` are equivalent to Part VII's forms.
- Elaboration: `lake env lean` gives two `sorry` warnings and nothing else. `#check @` on the three theorems and five definitions shows no lost binder. The one-tactic probes (`simp`; B := A) fail.
- Computation: the 1.3 instance was brute-forced, with both sides at four inputs in two readings, the Q = 7 variant and the doubled offsets (20 values, all as stated); the counts of 1.1 and the exponent Checks of 1.2, 1.3, 2.1, 3.3 and 3.4 were recomputed.
- Filed text: 11 sections compared; departures: none. Section numbers of other parts follow their designs (for example Part VI §14(b) is now §5.4(b)). The additions beyond the filed text are 1.1(d), 1.3(f), 2.2(e), 3.4(b), the Lean statements and the Checks.
- Automatic checks: all passed at this head. My reruns: the dependency check reports 0 problems (105 roadmaps, 479 edges); the section check reports 0 findings, and also 0 on a copy with § restored for Part IX, where the five ids are read against #8418.

Overlap check: read NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartV, NoPatchRuleByDiagonalizationPartIV, NoPatchRuleByDiagonalizationPartVIII and PlanarPricesInPositiveCharacteristic (no roadmap on main is in the vocabulary list). Owners of the objects this roadmap shares with them:
- (I4_φ): NoPatchRuleByDiagonalization §4.3 owns the named statement and 3.4(a) proves it; ArithmeticTensorPricesPartII §8.1(e) and PlanarPricesInPositiveCharacteristic §2.4 (e_m) state its instances with locators only, and are cited.
- The failure of the patch rule: owned by NoPatchRuleByDiagonalization §5.2 and cited.
- Tapes, faithful emissions and capsules: owned by Part V §§6.1–6.3.
- The bit calculus: owned by Part IV.
- Stage, tile and quota: homonyms of Part VIII's notions, recorded in the Conventions.

Nothing is owned twice.

Downstream use: (I4_φ), CP_φ ⇒ PB_φ in every reading, 6 clauses:
- φ → NoPatchRuleByDiagonalization §1.1 (`Reading`)
- CP_φ and compressions → its §3.4 (`CompressionProperty`, `HasCompression`, restated as there)
- PB_φ → its §4.2 (`PhaseB`, identical)
- soups, smallness and fastness → ArithmeticTensorPricesPartII §8.1 via its §3.1
- nearness → its §1.2
- the route → 2.2(e), 3.2(a) and (e), 3.3, with Part IV §6.4, Part V §6.2, Part VII §1.3 and Part IX §§4.1–4.2

Downstream use: PR_φ fails in every reading, 7 clauses:
- PR_φ → NoPatchRuleByDiagonalization §3.2
- HD_φ → Part V §8.1
- PR ⇒ CP → Part VIII §13.1, with Part II §§3.2, 4.3 and Part III §§2.4, 3.4, 7.4
- CP ⇒ PA → Part IX §11.1, with Part IX §§1.3, 3.3
- CP ⇒ PB → 3.4(a)
- the diagonal → NoPatchRuleByDiagonalization §5.1(a)
- large scales → its §1.3

Downstream use: CR fails, 4 clauses:
- CR → Part VI §1.1
- CR ⇒ PR dyadic → Part VI §5.4(b)
- ¬PR dyadic → 4.1(b)
- the two-error corollary → Part VI §1.1(a) with ArithmeticTensorPrices §5.1

The last statement is not restated in Lean; its equivalent is ArithmeticTensorPricesPartII's `not_crossingRule`, as the module docstring says.

Source independence: 18 passages compared with 1 source (the 11 sampled statements at their locators, the headers of PhaseBProfile and PhaseBRows against the openings of Layers 1 and 3, the token comment against 3.1, the `output` docstring against 3.2, the `PhaseB` docstring of SoupFast against the Lean docstring, the `decode` docstring against the route of 3.1(d), and the Final.lean header against 4.1), none shared. Largest share: OAI26lib, 11 of 11 Locator lines. Contents compared with OAI26lib's module order: independent. The needs chain forces the order (1.3 ← 1.1, 1.2; 2.1 ← 1.3; 2.2 ← 2.1; 3.1 ← 2.2; 3.2 ← 3.1; 3.3 ← 3.2; 3.4 ← 3.3; 4.1 ← 3.4; 4.2 ← 4.1), and the layer boundaries differ from the files: Layer 2 spans the end of PhaseBProfile and PhaseBSlabs, and Layer 4 spans Final and FF/NoPatch.

Research link: 3.4 proves the last input (I4_φ) of the diagonal argument, and Layer 4 closes the failure of the patch rule (OAI26lib, FF/NoPatch.lean, `no_patch`) and of the crossing rule (D/Final.lean). The README says these serve the divisor-class and Ш statements of DivisorClassesOnSurfacesOverFiniteFields and the roadmaps on elliptic L-functions. Rests on the README and on OAI26lib (OpenAI, 2026).

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): every headline (phase B, the factorisation, the failures of the patch and crossing rules) is carried by OAI26lib (openai/math, commit 25d68c0, unrefereed). This meets the tests of published mathematics, personal mathematics, and importance and fit. The field is mathematics (combinatorics of port maps and Boolean circuits), and no cited repository is the author's.

## Not verifiable

- Nothing: every sampled locator was read in the cached text of OAI26lib at commit 25d68c0, and every cited section was read at its open head or on main.

## Source issues

- none

## For the human reviewers

- Licence: `PhaseB`, `Soup.SmallA`, `Soup.SmallB`, `Soup.FastA` and `Soup.FastB` in `Suggested.lean` agree in name and statement with openai/math, lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal/SoupFast.lean and Soup.lean. The filed text reports the repository's licence as Apache-2.0, and `sources.toml` records the host as `author-page`.
