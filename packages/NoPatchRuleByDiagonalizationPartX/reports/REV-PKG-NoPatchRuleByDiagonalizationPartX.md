<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44135#issuecomment-8006153400 -->
Review (claude) of 3b7d188

Verdict: accepted

**Source independence:** 9 passages compared with 1 source (the comments and docstrings of four files of OAI26lib against the README's definitions of 1.2, 1.3 and 3.1, the route of 3.1(d), 1.3(e), 2.2(a) and three docstrings of `Suggested.lean`), none shared; largest share OAI26lib, 11 of 11 Locator lines; contents compared with OAI26lib's file order: independent (Layer 1 is part of one file, Layer 2 spans two, Layer 3 two, Layer 4 several, and the order is forced by the needs chain above).

**Research link:** 3.4 proves the last input of the diagonal argument and Layer 4 closes the failure of the patch rule and of the two-error crossing rule, which the README says serve the divisor-class and Ш statements of DivisorClassesOnSurfacesOverFiniteFields and the roadmaps on elliptic L-functions; rests on the README and on OAI26lib (OpenAI, 2026).

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit for OAI26lib (openai/math, folder lean/OAI, read at commit 25d68c0; unrefereed), which carries every headline and notion here; the field is mathematics (finite sums over multisets, tensors), verified from the statements.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: no finding. Every statement of the eleven sampled sections was recomputed or read against the formal library at its locator, every supplier citation was resolved at the supplier's current text, `Suggested.lean` elaborates with `sorry` as its only warning, and the package carries the filed text without departure. There are three small corrections and one format note, none blocking.

## C01 — The dependency lines cite Part IX without the section sign, in a roadmap that has sections 1.3, 3.3, 4.1 and 4.2 of its own

In the *Needs* lines of 3.1, 3.3 and 4.1 (lines 237, 302 and 382) and in the Dependencies paragraphs of Layers 3 and 4 (lines 352 and 422), the five sections of NoPatchRuleByDiagonalizationPartIX are written `NoPatchRuleByDiagonalizationPartIX 4.1`, `… 4.2`, `… 1.3`, `… 3.3` and `… 11.1`, while the prose, the table of 4.1 and the supplier contracts write the same sections with `§`. A reader of line 382 meets "…PartIX 1.3; …PartIX 3.3" a few words after this roadmap's own "3.4", and the house form for another roadmap's section is the full name with a sign.

I checked what the form costs today. Each of the five ids heads the cited section in Part IX's accepted design (`packages/NoPatchRuleByDiagonalizationPartIX/design/README.md`: 1.3 The class (GA), 3.3 The class (MS), 4.1 Balance as inequalities, 4.2 Emission of socket charges, 11.1 Compression implies phase A), and each states what is used (rows of the citation table below). When I tested them, the signed form and the form "Layer 4 (its section 4.1)" are both unreadable to the section check at present, because Part IX has no README outside the board; so the bare form is the only one that passes now, and I do not raise it as a finding. The smallest change, to make when Part IX's README is readable (at the latest when this roadmap is ported): restore the sign on those five lines, `NoPatchRuleByDiagonalizationPartIX §4.1`, `§4.2` and `§§1.3, 3.3 and 11.1`, with the ids Part IX carries then.

## C02 — Section 2.1 uses "the packet presentation of 1.3", which 1.3 never defines

The word of a key and a packet (2.1, line 150) is "the code of (k, u) in the product of A's key presentation and the packet presentation of 1.3", and the slab of 2.1(a) depends on that code. Section 1.3 defines the presentation of the public coordinates (line 99) but mentions a presentation of packets only inside the route of (e) (line 122), by its length "(B(10^200) + 4) + (a₀ + 2)", without saying which presentation it is. An implementer must guess it from the length. The library's choice is the product of the public-coordinate presentation with the signed-integer presentation of bound a₀ (OAI26lib, D/PhaseBProfile.lean, Starter.packetCodec), and the length quoted is that of this product by NoPatchRuleByDiagonalizationPartIV §2.1. Add one item to the definitions of 1.3: "the *packet presentation*: the product (NoPatchRuleByDiagonalizationPartIV §2.1) of the presentation of the public coordinates and the presentation of the integers of absolute value at most 2^(a₀)".

## C03 — The module docstring calls the failure of the crossing rule with integer errors "the statement of ArithmeticTensorPricesPartII §8.1", which states the two-error form

The docstring of `Suggested.lean` (lines 36–40) says that "the failure of the crossing rule with its two-error form (README 4.2) is the statement of ArithmeticTensorPricesPartII §8.1" and is stated in that roadmap's file. That file states `not_crossingRule` for the two-error rule of ArithmeticTensorPrices §5.1; the rule CR of 4.2, with integer errors, is defined in NoPatchRuleByDiagonalizationPartVI §1.1 and its failure is stated in no Lean file. Nothing is lost, because Part VI's file states the equivalence (`crossingRule_iff_twoErrorCrossingRule`, its §1.1(a)), but a reader who looks for the first statement of README 4.2 where the docstring sends them does not find it. README 4.2 and the Conventions say it exactly; the docstring should say the same: "the two-error form is the statement of ArithmeticTensorPricesPartII §8.1 (`not_crossingRule` there), and the form with integer errors is equivalent to it by NoPatchRuleByDiagonalizationPartVI §1.1(a), stated in that roadmap's file".

## N01 — The Numbering convention points to a numbering the reader does not have

The bullet "Numbering" of the Conventions (line 28) maps "§1, §2, …" of "the lettered numbering of the plan of the ten parts" to the sections here. No file of the roadmap or of its suppliers contains that plan, so the first sentence helps nobody a year from now; the last sentence (which clauses are general forms of which) is the useful one. Would drop the first two sentences, or say where the lettered numbering can be read.

## Verified sound

**Elaboration.** `lake env lean` on `packages/NoPatchRuleByDiagonalizationPartX/Suggested.lean` from the content checkout at the pins: two `declaration uses sorry` warnings (lines 692 and 705), no other message. No `set_option`, no sorried data, no `lemma`, 87 declarations, each with a docstring. Imports: four Mathlib modules, all present at the pin; no Tau Ceti module, no roadmap module.

**Signatures.** `#check @` on the three theorems, compared with the README: `value_eq_sum_profiles` carries φ, the scale, `A.SmallA`, `A.FastA`, both numberings with their injectivity and the input (README 1.3(f)); `phaseB_of_compressionClause` carries the clause at `(10 ^ 1400) (10 ^ 1000 - 5 * 10 ^ 899) 10000 T₀` and concludes at every scale with `T₀ ≤ s.T` (README 3.4(b)); `phaseB_of_compressionProperty : ∀ φ, CompressionProperty φ → PhaseB φ` (README 3.4(a)). No binder is lost; the natural subtraction `10 ^ 1000 - 5 * 10 ^ 899` is positive, so no junk value enters.

**Restated objects agree with their owners.** Declaration by declaration, with docstrings removed: the 39 declarations restated from NoPatchRuleByDiagonalization (`Reading` … `PhaseB`, `PortMap` … `PortMap.Realises`, `LocalRule`, `LocalRule.Small`) are identical to those of that roadmap's `Suggested.lean` at its open head, up to one bound variable name in `PortMap.Connected`. `PortMap.IsPanel`, `IsRootMark`, `Assembles`, `IsConfiguration`, `Kit.IsConfig`, `Kit.cost`, `Kit.weightOf`, `CostGate`, `CostGate.Accepts`, `CostGate.coeff`, `bundleValue`, `Slab`, `Slab.value`, `Slab.Within` are identical to those of NoPatchRuleByDiagonalizationPartVIII's file; `HasCompression` differs only in the name of the index type; `Kit` differs by the field `heat`, as the README says; `CompressionProperty` is Part VIII's with the clause factored out as `CompressionClause`. All are in this roadmap's own namespace, so no fully qualified name is shared.

**Headline theorems** (README Summary): (1) phase B from one clause: stated (`phaseB_of_compressionClause`), with (I4_φ) derived (`phaseB_of_compressionProperty`); (2) the exact factorisation: stated (`value_eq_sum_profiles`); (3) the patch rule fails in every reading: this is the statement of NoPatchRuleByDiagonalization §5.2, stated as `not_patchRule` in that roadmap's file (opened: present), cited and named in the module docstring, not restated; (4) the crossing rule fails: `not_crossingRule` in ArithmeticTensorPricesPartII's file (opened: present) with the equivalence of Part VI's file (C03). I do not count (3) and (4) as statable headlines that are absent: each is another roadmap's stated theorem, and restating it here would state one theorem twice.

**Padding probe.** Each of the two sorried theorems was tried with `simp`, `rfl`, `infer_instance`, `exact?` and `aesop` on a copy of the file: all ten attempts fail. The third theorem is proved in two tactics from the second and is the filed headline (I4_φ); it is not a restated definition, a boundary case or a mirrored Check. No declaration is used nowhere.

**Names.** All 104 backticked names of the README resolve: 87 to declarations of `Suggested.lean`; `Fintype.orderIsoFinOfCardEq`, `Finset.sort`, `Finset.sortedLT_sort` (`Mathlib/Data/Finset/Sort.lean`), `StrictMono.orderIsoOfSurjective` (`Mathlib/Order/Hom/Set.lean`), `Multiset.filterMap` (`Mathlib/Data/Multiset/Filter.lean`), `Pi.single`, `StrictMono`, `Monotone`, `Multiset`, `finsum` at the Mathlib pin; `not_patchRule` and `not_crossingRule` in the two owners' files. The pinned Tau Ceti has no soup, kit, slab or presentation of this kind (searched by object).

**Adversarial table.**

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 sorted lists (a)–(d) | C = {0,1,2}, b = 0 and b = 1; n = 0; zero amount; repeated coordinate | b = 0: 1 + 6 + 12 + 8 = 27 = 3³ lists, b = 1: 1 + 12 + 48 + 64 = 125 = 5³; empty list has summary 0, load 0; ((c,0)) and () share summary 0; ((c,1),(c,1)) has entry 2 ≠ 1 | holds; both exclusions are needed | none |
| 1.2 public sums (a)–(d) | two rows charge 1, exponent −1; cancelling pair; sign at negexp; offsets from every processor | π = (2; 2, −2, 2), load 4 = 1 + 3; cancelling pair load 1; e(μ) = −D − 1 admitted with the wrong sign; N·cap in place of cap; b₀·B(10^200) + 3 = B(10^950 + 10^200) + 3 < B(10^960); 10^950·T + 10^200·T + B(10^200) ≤ 3·B(10^200) < B(10^220) | holds | none |
| 1.3(d)/(f), `value_eq_sum_profiles` | the README's five-row soup at the four inputs, both sides by brute force; Q = 7; offsets from both processors; maximal grouped load | dyadic −5/2, −5/4, 1/4, −1/2 and modulo 3: −2, −1, −1, −1 on both sides; Q = 7 gives −2, 5/4 (dyadic) and −1, 0 (mod 3) at (0,0), (1,0), others unchanged; both processors: −47/8, −69/16, −1, −3/2; largest grouped load of a valid multiset 8 | holds; the two wrong variants are separated | none |
| 1.3(f) injectivity | one row with c and count numbered alike; two rows numbered alike | value 2 against right side 1; value 6 = 1 + 2 + 3 against 1 + 2 + 4 = 7 | both hypotheses of injectivity are needed and stated in Lean | none |
| 1.3(e) count | exponents | Q·(B(10^200) + B(10^225) + 10^960·T + 1) ≤ 3N·B(peak − gap + 10^226) < N·B(z₀), as 3 < B(gap/2 − 10^226) | holds at every scale (T > 10^5000) | none |
| 2.1 slabs (a), (b) | exponents; n = 0 | P·t₀ = B(10^960 + 10^230) ≤ B(10^1100); (3·B(10^1100))^4 = 81·B(4·10^1100) < B(4·10^1100 + 1) ≤ B(10^1400); B(1000) + 10 ≤ B(10000); Q·t₀ = 3N·B(peak − gap + 10^230) < Ω; B(10^200) + B(10^225) ≤ t₀; terminals(0) = t₀ ≥ 1 | holds; the slab theorem of Part IV §6.4 gives exactly (b + k + 6)⁴ and w + 10 | none |
| 2.2 stage (a)–(e) | empty profile; modulo m; the count in (c) | bundle(∅) = κ_φ(0, 0) = 1 (the gate accepts (0,0)); Ω + 2 ≤ Ω·B(1); err(2) = 1/4; records ≤ 2^(B(10100)) at t = 10000; the clause used is (10^1400, z₀, 10000), 10000 ≥ 100 | holds; matches Stage.obtain_stage, which calls the property at this one triple | none |
| 3.1 decoding (a)–(d) | n = 1, t₀ = 2, bits swapped at position 0; slot forgotten; 3,000 random socket multisets over three keys; {r, r} | charge at (0,0,0) is 1 − 0 = 1 > 0; without the slot the totals are (1+0) − (0+1) = 0 at every (b, z); balance ⇔ all socket charges ≤ 0 in 3,000 of 3,000; two roots excluded by roots ≤ 1 | holds | none |
| 3.2 output soup (a)–(e) | cap; empty multiset; two jobs of one key | Ω·B(1) = N·B(z₀ + 1), z₀ + 1 = 10^1000 − 5·10^899 + 1 ≤ 10^1000 − 10^899; empty multiset valid ⇔ every l(δ) ≥ 0 and A's empty multiset valid; two roots at one key exceed the threshold 1 | holds | none |
| 3.3 fastness (outline) | the budget inequalities of the Check | 10^960·T + B(10100) < B(20000); 3·(B(20000) + 3) < B(21000); 2t₀ ≤ B(10^240); B(1) + 1 ≤ B(2); N·B(peak + 10^20) = 2^(B(10^6) + (peak + 10^20)·T) ≤ 2^(B(10^200)); D = 2^(2·B(10^6)) | the inequalities hold; the cost clauses are an outline, as the README says | none |
| 3.4 phase B (a), (b), the two Lean theorems | thresholds; caps; (b) ⇒ (a) | the threshold returned is that of the clause (Recut.stepFlavor returns the T of Stage.obtain_stage); cap ratio B(10^20 + 5·10^899 − 1); (a) from (b) elaborates in two tactics | holds | none |
| 4.1 the patch rule fails | the eleven rows of the table against the parts and the library; modulus 1 | 7 classes + 4 inputs = 11, each section opened and each declaration found; FF/NoPatch.lean supplies seven class terms, then PatchImpliesCompression, Host, phase A, Recut; 1/4 + 1/4 = 1/2 < 1; at modulus 1 the last inequality fails | holds as far as the named sections do, as the Route detail says | none |
| 4.2 the crossing rule fails | D = 1; A = 0 | D = 1 holds with C = 1 and A = 0 with no term (Part VI §1.1, Checks, opened), so the failure is at D ≥ 2, A ≥ 1; CR ⇔ two-error rule is Part VI §1.1(a) | holds given 4.1 and Part VI §5.4(b) | C03 (docstring) |
| Conventions | ω_φ(−1); z₀; Ω·B(1) | 1/2 dyadic, 0 modulo 2, μ = 2 in both; z₀ = peak − gap/2 = 10^1000 − 5·10^899 | holds | none |

**Sources, the seeded sample (all eleven sections).** The author flagged no locator as unverified. The 28 files of OAI26lib named in the Locator lines were read at commit 25d68c0. All 216 declaration names of the Locator lines and of the table of 4.1 are declarations of the files named. Statements read in full against the README: Sparse.summary, Sorted, read, load_eq, unique, exists_sorted (finite C, as the README says) for 1.1; Starter, the constants (B(10^950), B(10^960), B(10^220), 3·N·B(peak − gap), B(10^230), peak − gap/2), publicRow, offsets, publicExt, Admits for 1.2; Packet, Job, Allowed, Sorted, Ordered, Pure, Pass, factor, val_eq, profile_card for 1.3; terminals, terminal, slabs (size B(10^1400), width B(10000)) for 2.1; obtain_stage, bundle_near, value_near, bounds, bundle_eq for 2.2; Anchor, blank, token, tokens_iff, Good, good_iff, decode for 3.1; value_eq, small and fast as used by stepFlavor for 3.2–3.4; no_patch, diagonal_impossible, NoCrossing.assemblyStep, the private noCrossing, NoCrossing.assembled, hwAssembled and FF/Exact.lean impossible (which applies no_patch at the residue reading) for 4.1 and 4.2. The default instance of the reading is dyadic (D/Flavor.lean). Each supports the statement as written.

**Supplier citations** (every *Needs* item that cites another roadmap; open roadmaps read at their heads, ArithmeticTensorPrices on main, Part IX in its accepted design on the board).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | NoPatchRuleByDiagonalizationPartIV §4.6 | yes | yes: loads, load of a single entry | |
| 1.2 | ArithmeticTensorPricesPartII §8.1 | yes | yes: soups, validity, group sparsity, smallness, fastness | |
| 1.2 | NoPatchRuleByDiagonalization §1.3 | yes | yes: scales, N, D, processors | |
| 1.2 | NoPatchRuleByDiagonalization §1.4 | yes | yes: presentations, emissions | |
| 1.2 | NoPatchRuleByDiagonalizationPartIV §4.6 | yes | yes: load ≤ #μ·k, entries ≤ #μ·k·2^k, \|e(μ)\| ≤ #μ·2^k, loads add on a sum | |
| 1.3 | NoPatchRuleByDiagonalization §1.1 | yes | yes: ω_φ | |
| 1.3 | NoPatchRuleByDiagonalization §3.1 | yes | yes: the value S_φ(x) | |
| 1.3 | ArithmeticTensorPricesPartII §8.1 | yes | yes | |
| 1.3 | NoPatchRuleByDiagonalizationPartIV §2.1 | yes | yes: options, sums, their lengths | |
| 1.3 | NoPatchRuleByDiagonalizationPartIV §2.2 | yes | yes | |
| 1.3 | NoPatchRuleByDiagonalizationPartIV §3.4 | yes | yes: signed integers | |
| 1.3 | NoPatchRuleByDiagonalizationPartIV §3.5 | yes | yes: ν injective, the order ≺ | |
| 1.3 | NoPatchRuleByDiagonalizationPartV §6.1 | yes | yes: any linear order on α ∪ {none} | |
| 1.3 | NoPatchRuleByDiagonalizationPartV §6.2 | yes | yes: (i), (iv), with J and the states finite | |
| 1.3 | NoPatchRuleByDiagonalizationPartV §6.3 | yes | yes: (#K·e·#Q + 1)^t | |
| 2.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | |
| 2.1 | NoPatchRuleByDiagonalization §3.4 | yes | yes: slabs within a size and a width | |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §1.3 | yes | yes: connectives, selectors | |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §1.4 | yes | yes | |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §2.1 | yes | yes | |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §2.2 | yes | yes: products, families, options | |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §2.3 | yes | yes | |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §3.3 | yes | yes: bounded products | |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §3.5 | yes | yes | |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §4.2 | yes | yes | |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §4.3 | yes | yes | |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §4.5 | yes | yes: the test q = 0 | |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §6.4 | yes | yes: size (b + k + 6)⁴, width w + 10, \|γ\| ≤ 1 | |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §7.4 | yes | yes: padding is injective and keeps easiness | |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §8.2 | yes | yes | |
| 2.2 | NoPatchRuleByDiagonalization §1.2 | yes | yes: (b)(ii) | |
| 2.2 | NoPatchRuleByDiagonalization §3.4 | yes | yes: compressions, CP_φ, the Check on (0, 0) | |
| 3.1 | NoPatchRuleByDiagonalization §2.1 | yes | yes: each terminal at exactly one vertex | |
| 3.1 | NoPatchRuleByDiagonalization §3.3 | yes | yes | |
| 3.1 | NoPatchRuleByDiagonalization §3.4 | yes | yes | |
| 3.1 | NoPatchRuleByDiagonalizationPartV §6.2 | yes | yes | |
| 3.1 | NoPatchRuleByDiagonalizationPartVII §1.1 | yes | yes: realisations are panels; the Check on {r, r} | |
| 3.1 | NoPatchRuleByDiagonalizationPartVII §1.3 | yes | yes | |
| 3.1 | NoPatchRuleByDiagonalizationPartIX 4.1 | yes (accepted design) | yes: every set of keys, every finite multiset | C01 |
| 3.2 | ArithmeticTensorPricesPartII §8.1 | yes | yes | |
| 3.2 | NoPatchRuleByDiagonalization §3.1 | yes | yes | |
| 3.2 | NoPatchRuleByDiagonalizationPartV §6.2 | yes | yes: (i), (iii) | |
| 3.3 | ArithmeticTensorPricesPartII §8.1 | yes | yes | |
| 3.3 | NoPatchRuleByDiagonalization §§1.4 and 3.4 | yes | yes | |
| 3.3 | NoPatchRuleByDiagonalizationPartIV §§1.8, 2.1, 2.2, 2.3, 3.3, 3.4, 4.1, 4.2, 4.3, 4.5, 4.6, 7.4 and 8.2 | yes, each | yes: lookup at length ≤ r (1.8(b)), 3(⌈log₂ #Y⌉ + 3) (3.4), dense emission and transport (4.2), widening (4.6) | 4.1 is listed and not named in the route |
| 3.3 | NoPatchRuleByDiagonalizationPartIX 4.2 | yes (accepted design) | yes: cost 8k for k ≥ 1 | C01 |
| 3.4 | NoPatchRuleByDiagonalization §§1.2, 3.4, 4.2 and 4.3 | yes, each | yes: PB_φ, (I4_φ) | |
| 4.1 | NoPatchRuleByDiagonalization §§1.2, 1.3, 4.1, 4.2, 4.3, 5.1 and 5.2 | yes, each | yes: 5.1(b) names the same classes and inputs | |
| 4.1 | NoPatchRuleByDiagonalizationPartII §3.2 | yes | yes: (b) is (OL) | |
| 4.1 | NoPatchRuleByDiagonalizationPartII §4.3 | yes | yes: (SR) | |
| 4.1 | NoPatchRuleByDiagonalizationPartIII §2.4 | yes | yes: (NS) | |
| 4.1 | NoPatchRuleByDiagonalizationPartIII §3.4 | yes | yes: (PC) given (NS) | |
| 4.1 | NoPatchRuleByDiagonalizationPartIII §7.4 | yes | yes: (CS) | |
| 4.1 | NoPatchRuleByDiagonalizationPartV §8.1 | yes | yes: HD_φ in every reading | |
| 4.1 | NoPatchRuleByDiagonalizationPartVIII §13.1 | yes | yes: (I2_φ) given (PC), (OL), (SR), (CS) | |
| 4.1 | NoPatchRuleByDiagonalizationPartIX 1.3 | yes (accepted design) | yes: (GA) | C01 |
| 4.1 | NoPatchRuleByDiagonalizationPartIX 3.3 | yes (accepted design) | yes: (MS) given (GA) | C01 |
| 4.1 | NoPatchRuleByDiagonalizationPartIX 11.1 | yes (accepted design) | yes: (I3_φ) given (SR), (MS) | C01 |
| 4.2 | NoPatchRuleByDiagonalizationPartVI §1.1 | yes | yes: CR, (a), the Checks on D = 1 and A = 0 | |
| 4.2 | NoPatchRuleByDiagonalizationPartVI §5.4 | yes | yes: (b) | |
| 4.2 | ArithmeticTensorPrices §5.1 | yes (main) | yes: the two-error crossing rule | |
| 4.2 | ArithmeticTensorPricesPartII §8.1 | yes | yes: inputs (a)–(e), step 1 by real parts | |

The comparisons with PlanarPricesInPositiveCharacteristic §§2.4, 2.5, 3.2 and 3.3 (prose, not *Needs*) were opened too and say what the README reports.

**Dependency check.** Output: `depcheck: 99 roadmaps, 431 edges, 0 problem(s)`. No UPWARD or CYCLE line. Every supplier is earlier in the merge order; none is on the list of roadmaps never to be cited.

**Section check.** Output: `sections: 0 finding(s) against 9d758d839b92 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`, the nine open suppliers being read at their heads. The five Part IX citations are not read by it in their bare form (C01); I resolved them by hand. The chain of needs is 1.1, 1.2 → 1.3 → 2.1 → 2.2 → 3.1 → 3.2 → 3.3 → 3.4 → 4.1 → 4.2, with no cycle.

**Principles.** No route-specific shortcut (1.1(d), 1.3(f), 2.2(e), 3.4(b) state the general forms); no re-planned roadmap (the two closing statements and the socket lemma are cited to their owners); no computational algorithm; no gap, no addition (`additions.json` is empty and the plan declared none); no machine path, no pull-request number, no date in the text.

**Duplication audit.** Sorted packet lists, public sums, jobs, profiles, stages, decorated rows and the output soup occur in no roadmap on main and in no open roadmap (searched by object); the sibling parts name this part only in their lists of consumers. No id this README cites is dropped by an open pull request, none is defined only by an open revision, and no other open pull request changes this roadmap.

Overlap check: read NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartV, NoPatchRuleByDiagonalizationPartIV, NoPatchRuleByDiagonalizationPartVIII, PlanarPricesInPositiveCharacteristic; shared objects: PB_φ and (I4_φ) as named statements, owner NoPatchRuleByDiagonalization §§4.2 and 4.3 (this part owns the proof); the failure of the patch rule, owner NoPatchRuleByDiagonalization §5.2; tapes, faithful emissions and capsules, owner Part V §§6.1–6.3; the compression property, owner NoPatchRuleByDiagonalization §3.4 (restated in Lean by Part VIII and here in separate namespaces); nothing owned twice.

**Completeness.** Every section has its hypotheses, a Locator line, a *Needs* line and a Route detail; every layer has Examples and Dependencies; every Check I evaluated is true and separates a named wrong variant (table above).

Downstream use: (I4_φ), CP_φ ⇒ PB_φ in every reading, 5 clauses: reading → NoPatchRuleByDiagonalization §1.1; CP_φ → its §3.4 (`CompressionProperty`); PB_φ → its §4.2 (`PhaseB`); soups small and fast → ArithmeticTensorPricesPartII §8.1; the implication → 3.4(a), `phaseB_of_compressionProperty`.

Downstream use: the patch rule fails in every reading (NoPatchRuleByDiagonalization §5.2), 3 clauses: PR_φ → its §3.2; the eleven named statements → the table of 4.1 (Parts II, III, V, VIII, IX and 3.4 here); the diagonal → its §5.1; stated in Lean by its owner (`not_patchRule`).

Downstream use: the two-error crossing rule fails (ArithmeticTensorPricesPartII §8.1), 3 clauses: the rule → ArithmeticTensorPrices §5.1; CR and CR ⇔ two-error → Part VI §1.1; CR ⇒ PR dyadic → Part VI §5.4(b), with 4.1(b); stated in Lean by its owner (`not_crossingRule`).

**Filed text** (board issue 40922), section by section:

| filed section | in the package | result |
| --- | --- | --- |
| §1 | 1.1 (a)–(c); (d) added | same |
| §2 | 1.2 (a)–(d) | same; "Part I §5(a)–(b)" follows the soups to ArithmeticTensorPricesPartII §8.1, where NoPatchRuleByDiagonalization takes them from |
| §3 | 1.3 (a)–(e); (f) added | same |
| §4 | 2.1 (a), (b) | same |
| §5 | 2.2 (a)–(d); (e) added | same |
| §6 | 3.1 (a)–(d) | same; the lemma cited: NoPatchRuleByDiagonalizationPartIX §4.1, as filed |
| §7 | 3.2 (a)–(e) | same; (d) stated with its configuration |
| §8 | 3.3 | same, an outline as filed |
| §9 | 3.4(a); (b) added | same |
| §10 | 4.1 | cited: NoPatchRuleByDiagonalization §5.2, with the filed table and route |
| §11 | 4.2 | same; the two-error form cited: ArithmeticTensorPricesPartII §8.1 |

The filed statuses (complete route; exact statement with an outline for the cost clauses of §§4 and 8) are carried as "Route detail" lines; none is weakened. The filed end goal is named in the Summary in the README's words.

Filed text: 11 sections compared; departures: none

Source independence: 9 passages compared with 1 source (the comments and docstrings of four files of OAI26lib against the README's definitions of 1.2, 1.3 and 3.1, the route of 3.1(d), 1.3(e), 2.2(a) and three docstrings of `Suggested.lean`), none shared; largest share OAI26lib, 11 of 11 Locator lines; contents compared with OAI26lib's file order: independent (Layer 1 is part of one file, Layer 2 spans two, Layer 3 two, Layer 4 several, and the order is forced by the needs chain above).

Research link: 3.4 proves the last input of the diagonal argument and Layer 4 closes the failure of the patch rule and of the two-error crossing rule, which the README says serve the divisor-class and Ш statements of DivisorClassesOnSurfacesOverFiniteFields and the roadmaps on elliptic L-functions; rests on the README and on OAI26lib (OpenAI, 2026).

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit for OAI26lib (openai/math, folder lean/OAI, read at commit 25d68c0; unrefereed), which carries every headline and notion here; the field is mathematics (finite sums over multisets, tensors), verified from the statements.

## Beyond the filed text

The package adds 1.1(d), 1.3(f), 2.2(e) and 3.4(b) (general forms, each with a route), the computed Checks, the Comparisons and `Suggested.lean`. All were reviewed above; none is unsourced or untrue.

## Not verifiable

- The cost clauses of 2.1 and 3.3 are outlines in the README and in the filed text; I checked their budget inequalities (the Checks) and that the declarations they name exist, not the 52 budget goals of the library, and nothing was built from the library.
- NoPatchRuleByDiagonalizationPartIX has no README outside the board; its five sections were read in its accepted design, and their ids may still move at its package stage.
- Automatic checks set aside as false positives: the lead "NoPatchRuleByDiagonalizationPartIX §4.1 found nowhere" (the section is in the accepted design); the "Lean names found nowhere" leads (all 22 are declarations of this package's `Suggested.lean`); the same-name library hits for `LocalRule.Small` and `Balanced` (Mathlib's `Balanced` is a notion of topological vector spaces, in another namespace).

## Source issues

- none

## For the human reviewers

- **Licence.** `Suggested.lean` reuses names of openai/math (Apache-2.0, per the filing) for its Layer 1 definitions (`publicRow`, `publicExt`, `publicThreshold`, `Admits`, `Packet`, `Job`, `net`, `temperature`, `Allowed`, `factor`, `block`, `packetLimit`, `quota`; D/PhaseBProfile.lean); statements are rewritten.
- **Scope.** The only source is a machine-written, unrefereed Lean library, read as text and not built; decision 1 covers it. Two sections (2.1, 3.3) rest on outlines.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3b7d18805c372235c7ce931eb3892f83908745db", "job": "REV-PKG-NoPatchRuleByDiagonalizationPartX", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
