<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46561#issuecomment-8100027572 -->
Red team round 2 pass a (claude) of b5d1d34

Verdict: accepted

**Source independence:** 11 passages compared with 3 sources (8 of OAI26TSF and OAI26BSD against 5.35 and 4.27, 3 of OAI26lib against 2.13), none shared beyond titles of sections and forced formulas; largest share OAI26lib, 35 of 51 locators; contents compared with OAI26lib's folders as the README's locators give them: sections correspond to its files, as the filed text arranges them, in the order the *Needs:* lines force (3.16 → 3.17 → 3.18 → 3.19; 4.20 → … → 4.27; 5.28 → 5.29 → 5.30 → 5.36 → 5.31 → 5.33 → 5.34); reported to the human reviewers, not a finding.

**Research link:** the roadmap states the stage data and the supply for Theorem 15.1 "Interpolation at all retained places" of OpenAI (2026), *Finiteness of Tate–Shafarevich groups*, and the matching construction of OpenAI (2026), *On the Birch and Swinnerton-Dyer Conjecture*; 4.27 is the collection's form of Theorem 8.19 there. Rests on the README Summary and on both texts, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for OAI26TSF, OAI26BSD and OAI26lib, unrefereed preprints and a Lean library of openai/math (read). Field: number theory. No cited author matches the pull request's author. Fit: one of its eighteen supplier roadmaps is on main.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Round 2. No new finding; two format notes (N01, N02), neither blocking. The one finding of round 1 (the supplier SimultaneousArithmeticRealization has no text and no line in the merge order) was answered "not actionable in this package"; I checked the reason against the board as it is now and it holds, so the finding is settled and is not raised again. It remains a fact for whoever ports the package (last section). All eight small corrections and notes of round 1 are repaired, and no repair introduced an error. The whole README (933 lines, 36 sections) and `Suggested.lean` (6 declarations) were read again, and the filed text was compared section by section.

## Earlier findings at this head

| earlier remark | state | witness at this head |
| --- | --- | --- |
| Round 1, pass a, the finding: SimultaneousArithmeticRealization has no roadmap text and no place in the merge order | settled (answered "not actionable in this package"; the reason holds) | `merge-order/ORDER.txt` still has Parts II–V of that roadmap and no line for the base roadmap; `packages/SimultaneousArithmeticRealization/` holds a filed text, a triage and two design reviews, no design. The package cannot place another roadmap in the merge order, and restating eleven of its sections here would plan them a second time. The one thing the finding asked the text to settle is settled: Conventions, "Letters with two meanings" (line 57) now ends "The mark of a table g, written gate(g) in 1.3(b) and 1.7(c) as in the formal library, is the mark that SimultaneousArithmeticRealization §3.12(d) writes table(g)." |
| Pass a, C01: "every definition of Layers 3 and 4" is WAPI-free | repaired | line 55: "Score, Booking, OffBook and every other definition of Layers 3 and 4 are WAPI-free", after the sentence that puts the choreography of 3.19(c) under WAPI |
| Pass a, C02 and pass b, C02: the Check "ℚ" of 1.2 at an empty set of primes | repaired | line 120: "For Π = ∅ in (c), there are no places and both counts are 0; the set primes of a scenery is never empty, as it contains q (a)." Computed: 0·[K : ℚ] = 0 |
| Pass a, C03: form and common denominators against the twist and Denom of InterpolationAtRetainedPlaces §3.14 | repaired | line 377: "With one input and d a positive integer, form(A, d, σ) is the twist and a common denominator is Denom of InterpolationAtRetainedPlaces §3.14"; also in Scope (line 830) and the contract (line 859). Opened §3.14 of that roadmap's board design: Denom(A, d) is d ∈ ℕ, d > 0, every d·A(σ) integral; twist(A, d, σ)(p₁, p₂) = d·p₂ − act(d·A(σ))(p₁). Agrees |
| Pass a, N01: supplier ids only in the Dependencies paragraphs | repaired where a head can be read | ObstructionToMixingPartIII is now signed on the *Needs:* lines of 1.4 (§6.21), 2.10 and 2.11 (§6.20) and 2.13 (§§6.20 and 6.21); the section check resolves them. The five suppliers with no readable head keep the pointer form, which the Conventions describe |
| Pass a, N02: worked values of tix at n = 0, 1 | repaired | line 62 calls them values of the formula and adds that a dial has n ≥ 10^6; the Layer 3 Example (line 448) is restated at n = 10^6: (10^6 + 1)^(−2) = 1/(10^12 + 2·10^6 + 1) < 10^(−12) |
| Pass a, N03: OAI26BSD Definition 3.29 spans two pages | repaired | "pp. 50–51" in 5.35 (line 786), in References (line 932) and in `sources.toml`. The definition opens on p. 50 (OAI26BSD line 2451) |
| Pass b, C01: ht_k + rebate ≤ ht_x in 4.24(vi) is the kernel clause of Grading | repaired | line 553 now derives it from the kernel clause of PressureLawsAndTaggedPackets §2.3 "at the ticket 0 and the depths 0, with r ≥ 0 and the monotonicity of tickets". Opened §2.3 at its head: liquid_k(t) + r + rebate_a(x, f) + wt·Σ d_σ·H_x(f) ≤ liquid_x(σ ↦ t_σ + exact(d_σ, f)); at t = 0, d = 0 the right side is liquid_x(exact(0, f)) ≤ liquid_x(0) by the second bullet of §2.3, and r ≥ 0 is dropped. The contracts (lines 903 and 919) say the same |
| Pass b, N01: *Needs:* lines omitting own sections | repaired | 5.33 has 1.1; 5.34 has 1.1 and 1.8; 1.8 has 1.4; 3.18 has 1.3; 5.35 has 5.31; the Dependencies paragraphs of Layers 1, 3 and 5 agree. No cycle: 1.4 needs 1.1 and 1.2 only, 1.3 needs 1.2, 5.36 needs nothing of 5.31 or 5.35; the section check prints none |

New errors from the repairs: none found. The two sentences the repairs added about another roadmap's text that cannot be opened (a dial has n ≥ 10^6 and N ≥ 10^6; the mark table(g)) agree with the filed text of SimultaneousArithmeticRealization (board issue 41546, §7 "N, n, H, M, L, G ≥ 10^6" and §12).

## N01 — Two routes cite a supplier's section by a bare sign where this roadmap has a section of the same number

In the route of 1.1 (line 86) "the fit of §1.7(d)" and in the route of 5.30(a) (line 681) "by s.t² (§1.6(b))" mean RestrictionSpacesOfStations §1.7(d) and §1.6(b), named earlier in the same sentence; this roadmap has its own 1.7 and its own 1.6(b), so a reader can take them for those. Write the roadmap's name before the sign in both places. (The bare "§5.14(…)" in the routes of 1.1, 1.8, 2.10 and 2.11 cannot be misread, this roadmap having no 5.14.)

## N02 — RestrictionSpacesOfStations §1.20 is in the contract and in the Lean docstrings but on no *Needs:* line

The row-sum size through which rowHt is defined is listed under that supplier (line 887) and named in Conventions and Scope, while the *Needs:* line of 3.19, the only section that uses it, cites §§1.1 and 1.2. Adding §1.20 there (`RestrictionSpacesOfStations §§1.1, 1.2 and 1.20`) would let the merge-order tools see the edge.

## Declarations of Suggested.lean

The file has no `variable` line; every binder is in the declaration's own signature. The elaborated types the worker lists were compared with the source and with README 3.19(a).

| declaration | context | value computed | against README |
| --- | --- | --- | --- |
| `rowSumSize` (def) | `[Field K] [NumberField K] [Fintype m] [Fintype n]` | ℚ(i), A = (1, i): row sum 2 at both embeddings, value 2; no rows: sup over the empty set, 0 | RestrictionSpacesOfStations §1.20, same body as that roadmap's own file (other namespace) |
| `logHouse` (def) | `[Field K] [NumberField K]` | logHouse 0 = log max(1, 0) = 0; logHouse 2 = log 2 | §1.1 of that roadmap; README "house(d)" |
| `rowHt` (def) | as `rowSumSize` | (1/2) over ℚ: log max(1, 1/2) = 0 | §1.1 |
| `Clears` (def) | as `rowSumSize` | b = 0 excluded by the first conjunct (else it would clear every matrix at 0); b = 2 clears (1/2) at log 2 | §1.2 |
| `commonPrice` (def) | index type `α` arbitrary | α empty: the set is ℝ, `sInf` = 0; α a point, A = (1/2): log 2 | §1.2 |
| `finite_setOf_commonPrice_lt` (theorem) | `[Finite σ] [Fintype ι] [Fintype κ]`, any universes | ℚ, 1 × 1, σ a point, r = 1: b ∈ {±1, ±2}, b·a ∈ {0, ±1, ±2}, so a ∈ {0, ±1, ±2, ±1/2}, seven families; σ empty: one family, price 0; ι or κ empty: one family; r ≤ 0, σ nonempty: price ≥ 0, empty set; σ infinite (excluded): A_k = (2^(−k)) has `sInf ∅` = 0 < 1 on infinitely many families, so `[Finite σ]` is needed | 3.19(a), same generality |

Headline theorems of the README: the premises (2.13), finite menus (3.19(a)) with Retail (3.18, 3.19(b)–(c)), the four supplies (4.27), stock at a playhouse (5.31 with 5.36, 5.32, 5.34). Only 3.19(a) is statable at the pins and it is stated; the module docstring names each of the others with the carriers it lacks (internal types and scales, dials, theaters, hosts, SKUs, desks, tags, playhouses), none of which is in the pinned Mathlib or Tau Ceti. Padding: none; the theorem is not one library lemma (it needs the clearing scalar of the supplier's §1.2(c) and a quotient of two finite sets), and the five definitions are needed to state it.

## The adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 order of the scales | K = 510000000; indices 2, 3, 4·10^8; 6·10^8; 7·10^8 | 4·10^8 < K − 1 = 509999999, so Q_(4·10^8) < Q_(K−1) and 1 ≺_(Q_(K−1)) Slack_i; Slack_0 = 2^(Qbits_K) = Q_K = Ej_0; 7·10^8 ≥ K + 1, so 1 ≺_(Ej_54) Q_(K+1) ≤ T | holds, by §5.14(b), (d), (e) of the supplier as read | none |
| 1.2(c) | ℚ(i), Π = {2, 3}; ℚ(∛2); Π = ∅ | 2·2 = 4 places, weight 1/2 each, 1 per prime; 3·#Π; 0 | holds; prime ideals would give 2 | none |
| 1.9 and 2.11 logUnit | n = 10; x = 2 | ⌊14.427⌋ = 14, 2^14 = 16384 ≤ e^10 = 22026.5 < 2^15; ⌊2.885⌋ = 2, 2·log 2 = 1.386 ∈ [1, 2], rounding to 3 gives 2.079 > 2 | holds | none |
| 2.10 drum | N0 = 2^(Qb/2^13), Qb = Qbits_K = 2^(idx^(K+1)) | 5/2^13 = 0.00061035 ≥ 0.00057 > 4/2^13 = 0.00048828; (2·N0^5)^(17/16) = 2.09·N0^5.3125 ≤ N0^6/2; e^(1/2) = 1.6487 < 2; log₂H = J^5 = N0^30; Qbits_(2·10^9) = 2^(idx^(2·10^9+1)) ≤ J needs idx^(2·10^9+1) ≤ 6·Qb/8192, true as Qb is exponential in idx^(K+1) (note 2·10^9 > K: the bound is not Q_(2·10^9) ≤ Q_K) | holds | none |
| 2.11 pitch | clauses of a dial | 2·10^6·Qb/8192 ≤ Qb^76; 300000·Qb^21 ≤ Qb^76; idx^(10^9+1) ≤ 30·Qb/8192 (n ≤ H); 1000·2^(40Qb/8192) ≤ 2^(Qb^21); N0^200·10^5 ≤ bell^10 | holds | none |
| 2.12 capacities | Cloud_i = exp(Slack_i) (supplier §5.14(d)) | Qb^15 < 2^(Qb/idx^(6.4·10^8)), so Ej_14 < Cloud_(6.4·10^8); log Cloud_(6.3·10^8) = Slack_(6.3·10^8) ≤ 2^(Qb/idx^(6.3·10^8)) ≤ 2^(40Qb/8192) = N0^40 = log(1/s) | holds | none |
| 3.16 Check and Example | ℚ, A = (1/2), (x; y) = (2; 1), d = 2, 1 | d = 2: 2·1 − 2 = 0; d = 1: act((1/2)) = 0, form = y ≠ y − x/2 | holds | none |
| 3.18 Check | (e_u, h_u) = (1, 1), (e_w, h_w) = (0, 0), ask (1, 1/2) | regret u = 1/2, regret w = 1; w's entropy shortfall 1 > 1/2 + tix | holds | none |
| 3.19(b) | ε = 1/4, b = 1; the band chain | nine boxes −4, …, 4; log b.a ≤ log s_y.a ≤ log s_x.a + tix and log s_x.b ≤ log s_y.b + tix ≤ log b.b + tix | holds | none |
| 3.19 Check, the menu | ℚ, r = 1 | seven families, as in the table above; 1/3 needs 3 ∣ b, 3/2 needs \|b·a\| ≥ 3 > e | holds | none |
| 4.20 Check | D = Pad × L × Arch K, ρ = pad | base = n·pad·#L·deg/pad = n·rods = par | holds | none |
| 4.22(b) and its Check | ℚ, kit (1), A_j = (1), u = v = q = 0, x_j = −1, y = 1 | surcharge = 0 + 0 + 1 = 1; form = 1 + #J ≤ (#J + 1)·e^8; e^8 = 2980.96 < 1 + #J from #J = 2980 | holds; the term log(#J + 1) is needed | none |
| 4.22(d) Check | ℚ(∛2) | Gal trivial, [K : ℚ] = 3; 3·#I·#L coordinates against C·D·#I = 9·#I·#L | holds | none |
| 4.24(i), (v) | g = 1 | e^W + 2e^(W−g−4) ≤ e^W(1 + e^(−g)) as 2 ≤ e^4 = 54.6; 1 + 2/e = 1.736 > e^(1/e) = 1.445; floor ≥ e_x/#I − H_x(output)/#I ≥ C(Σu + v − bill) − 2CD·e^(−g) + gap | holds | none |
| 4.24(vi) as repaired | t = 0, d = 0, any request; the empty request | ht_k + r + rebate ≤ liquid_x(exact(0, f)) ≤ ht_x; rebate 0 at the empty request gives "so price ≤ C·dutyB" | holds | none |
| 4.25(i) | D²·#L = C·D | h·#I·C·D·(W − m·log p + 2e^(−g)) + #I·h·m·log p·C·D − #I·r_j = h·#I·C·D·(W + 2e^(−g)) − #I·r_j; g ≤ W − m·log p since W ≥ top + g | holds | none |
| 4.27(iv) | substitution of gap | rods·entry + gap ≤ floor ≤ rods·boxOffice, depth ≥ 0, so #primes·depth·gap ≤ #primes·depth·rods·(boxOffice − entry) | holds | none |
| 5.28 | n = Ej_74 | tix ≈ 2^(−2·Qb^75) > trim = 2^(−100·Qb^76) | n above every power of Ej_75 is needed | none |
| 5.29, 5.33 Checks | band (1, 2), thickness 1 | ℓ = log 2, μ_b = 1/2, μ = log 2, ν = 1/2; earn = −0.693 | holds | none |
| 5.30(a) | n = 10, s.t = 1/4; the bounds on μ_b | m = 3, m/n − s.t = 0.05; 1/b ≤ μ_b/ℓ ≤ 1/a from 1 − a/b ≤ log(b/a) ≤ b/a − 1; μ_b/2 ≤ μ_b·log(2/ℓ) as log(2/log 2) = 1.06; due/n² and s.t·(w·μ_b + s.t·κ) agree term by term | holds | none |
| 5.30(c) | master = bar² moderate at R | master + 2 < n, master + 1 < rolls/2; n·master + 1 ≤ n² | holds | none |
| 5.30(d) | curtain at q = n·w, g = fader, J = Pod | W = overhead + n·w + 2·overhead + hlog(\|Pod\|ₕ + 1) + fader + 10 | holds | none |
| 5.31(iv) | factor 1 | fare(y) − s.t·ν·rd/2 = y·ν + coeff·self = cash; #primes·2·bar·(boxOffice − entry)/n is moderate times tiny | holds | none |
| 5.36 | a = max(min(e, r/par), 0), b = max(p/rent, h) | 0 ≤ a ≤ max(r/par, 0); e − a ≲ 0; 0 ≤ b − h ≲ 0; a, b moderate, below ceiling = Ej_55^4 | holds | none |

## Supplier citations

Every section is new to the roadmap repository, so every citation is listed: the items of each *Needs:* line that cite another roadmap, then the items of the layer's Dependencies paragraph for that section. "Board design" is the accepted design of a roadmap in the merge order with no pull request yet. 5.35 cites no roadmap.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RestrictionSpacesOfStations §§1.4, 1.5, 1.6 and 1.7 | yes (open head) | yes | §§1.1, 1.2 and 1.20 read in full this round; the others by heading and subject |
| 1.1 | HyperfiniteLengthCategories §§2.4 and 3.6 | yes (board design) | yes | board design; heading and subject |
| 1.1 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 4.12 and 5.14 | yes (board design) | yes | board design; §5.14(b)–(e) read in full this round |
| 1.2 | RestrictionSpacesOfStations §§1.4 and 1.5 | yes (open head) | yes | §§1.1, 1.2 and 1.20 read in full this round; the others by heading and subject |
| 1.2 | PressureLawsAndTaggedPackets §1.1 | yes (open head) | yes | §2.3 read in full this round; the others by heading and subject |
| 1.2 | PressureLawsAndTaggedPacketsPartII §1.3 | yes (open head) | yes | heading and subject |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §§2.2 and 5.10 | yes (open head) | yes | heading and subject |
| 1.2 | SimultaneousArithmeticRealization §§1.1, 2.7, 2.8 and 2.9 | no text at any head, on main or as a board design | not checkable | the round-1 finding on this supplier, settled by its repair; the family-numbered sections of its filed text (board issue 41546) state what is used |
| 1.3 | SimultaneousFeasibilityOfPrices §1.6 | yes (open head) | yes | §1.3(b) read; §§1.5, 1.6 by heading and subject |
| 1.3 | GlobalAndLocalRegisters §§1.2 and 1.3 | yes (open head) | yes | read in full this round |
| 1.3 | SimultaneousArithmeticRealization §§3.12, 3.13, 3.14 and 3.15 | no text at any head, on main or as a board design | not checkable | the round-1 finding on this supplier, settled by its repair; the family-numbered sections of its filed text (board issue 41546) state what is used |
| 1.3 | InterpolationAtRetainedPlaces §6.20 | yes (board design) | yes | board design; §3.14 read, the others by heading and subject |
| 1.4 | ObstructionToMixingPartIII §6.21 | yes (open head) | yes | §6.21 read in full this round; §6.20 by heading and the repair's quotation |
| 1.4 | HyperfiniteLengthCategories §2.5 | yes (board design) | yes | board design; heading and subject |
| 1.5 | GlobalAndLocalRegisters §2.5 | yes (open head) | yes | read in full this round |
| 1.5 | PressureLawsAndTaggedPackets §1.5 | yes (open head) | yes | §2.3 read in full this round; the others by heading and subject |
| 1.5 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes (open head) | yes | heading and subject |
| 1.5 | HyperfiniteLengthCategoriesPartII §§1.2 and 4.12 | yes (board design) | yes | board design; §5.14(b)–(e) read in full this round |
| 1.5 | HyperfiniteLengthCategoriesPartV §§1.1 and 1.2 | yes (board design) | yes | board design; heading and subject |
| 1.6 | GlobalAndLocalRegisters §§3.7 and 3.8 | yes (open head) | yes | read in full this round |
| 1.6 | SimultaneousArithmeticRealization §§2.7, 2.8 and 3.14 | no text at any head, on main or as a board design | not checkable | the round-1 finding on this supplier, settled by its repair; the family-numbered sections of its filed text (board issue 41546) state what is used |
| 1.6 | HyperfiniteLengthCategoriesPartII §4.12 | yes (board design) | yes | board design; §5.14(b)–(e) read in full this round |
| 1.7 | SimultaneousFeasibilityOfPrices §1.3 | yes (open head) | yes | §1.3(b) read; §§1.5, 1.6 by heading and subject |
| 1.7 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes (open head) | yes | heading and subject |
| 1.7 | GlobalAndLocalRegisters §3.9 | yes (open head) | yes | read in full this round |
| 1.7 | SimultaneousArithmeticRealization §§1.1, 1.2, 3.13, 3.14 and 3.15 | no text at any head, on main or as a board design | not checkable | the round-1 finding on this supplier, settled by its repair; the family-numbered sections of its filed text (board issue 41546) state what is used |
| 1.8 | GlobalAndLocalRegisters §5.15 | yes (open head) | yes | read in full this round |
| 1.8 | SimultaneousArithmeticRealization §2.7 | no text at any head, on main or as a board design | not checkable | the round-1 finding on this supplier, settled by its repair; the family-numbered sections of its filed text (board issue 41546) state what is used |
| 1.8 | HyperfiniteLengthCategoriesPartII §5.14 | yes (board design) | yes | board design; §5.14(b)–(e) read in full this round |
| 1.9 | RestrictionSpacesOfStationsPartII §1.4 | yes (open head) | yes | §3.13 (booking, bookingNum) read; the others by heading and subject |
| 1.9 | RestrictionSpacesOfStationsPartIII §2.7 | yes (open head) | yes | §1.6(d) (sepBill) read; the others by heading and subject |
| 1.9 | HyperfiniteLengthCategories §3.7 | yes (board design) | yes | board design; heading and subject |
| 2.10 | SimultaneousFeasibilityOfPrices §1.5 | yes (open head) | yes | §1.3(b) read; §§1.5, 1.6 by heading and subject |
| 2.10 | ObstructionToMixingPartIII §6.20 | yes (open head) | yes | §6.21 read in full this round; §6.20 by heading and the repair's quotation |
| 2.10 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2 and 5.14 | yes (board design) | yes | board design; §5.14(b)–(e) read in full this round |
| 2.10 | HyperfiniteLengthCategoriesPartV §1.1 | yes (board design) | yes | board design; heading and subject |
| 2.11 | ObstructionToMixingPartIII §6.20 | yes (open head) | yes | §6.21 read in full this round; §6.20 by heading and the repair's quotation |
| 2.11 | HyperfiniteLengthCategories §§2.5 and 3.7 | yes (board design) | yes | board design; heading and subject |
| 2.11 | HyperfiniteLengthCategoriesPartII §5.14 | yes (board design) | yes | board design; §5.14(b)–(e) read in full this round |
| 2.12 | HyperfiniteLengthCategories §3.6 | yes (board design) | yes | board design; heading and subject |
| 2.12 | HyperfiniteLengthCategoriesPartII §§1.2, 4.12 and 5.14 | yes (board design) | yes | board design; §5.14(b)–(e) read in full this round |
| 2.13 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes | §2.3 read in full this round; the others by heading and subject |
| 2.13 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes (open head) | yes | heading and subject |
| 2.13 | ObstructionToMixingPartIII §§6.20 and 6.21 | yes (open head) | yes | §6.21 read in full this round; §6.20 by heading and the repair's quotation |
| 2.13 | SimultaneousArithmeticRealization §§1.1, 2.7, 3.15, 4.16 and 4.17 | no text at any head, on main or as a board design | not checkable | the round-1 finding on this supplier, settled by its repair; the family-numbered sections of its filed text (board issue 41546) state what is used |
| 2.13 | HyperfiniteLengthCategories §2.5 | yes (board design) | yes | board design; heading and subject |
| 2.14 | GlobalAndLocalRegisters §§1.1, 1.2, 1.3 and 1.4 | yes (open head) | yes | read in full this round |
| 2.14 | PressureLawsAndTaggedPackets §§1.1, 1.4 and 2.1 | yes (open head) | yes | §2.3 read in full this round; the others by heading and subject |
| 2.14 | SimultaneousArithmeticRealization §§3.12 and 3.15 | no text at any head, on main or as a board design | not checkable | the round-1 finding on this supplier, settled by its repair; the family-numbered sections of its filed text (board issue 41546) state what is used |
| 2.15 | GlobalAndLocalRegisters §5.15 | yes (open head) | yes | read in full this round |
| 2.15 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes | §2.3 read in full this round; the others by heading and subject |
| 2.15 | HyperfiniteLengthCategoriesPartII §§1.2 and 5.14 | yes (board design) | yes | board design; §5.14(b)–(e) read in full this round |
| 2.15 | HyperfiniteLengthCategoriesPartV §§1.1 and 1.2 | yes (board design) | yes | board design; heading and subject |
| 3.16 | RestrictionSpacesOfStationsPartII §1.3 | yes (open head) | yes | §3.13 (booking, bookingNum) read; the others by heading and subject |
| 3.17 | SimultaneousArithmeticRealization §3.12 | no text at any head, on main or as a board design | not checkable | the round-1 finding on this supplier, settled by its repair; the family-numbered sections of its filed text (board issue 41546) state what is used |
| 3.18 | RestrictionSpacesOfStations §1.2 | yes (open head) | yes | §§1.1, 1.2 and 1.20 read in full this round; the others by heading and subject |
| 3.18 | SimultaneousArithmeticRealization §3.12 | no text at any head, on main or as a board design | not checkable | the round-1 finding on this supplier, settled by its repair; the family-numbered sections of its filed text (board issue 41546) state what is used |
| 3.19 | RestrictionSpacesOfStations §§1.1 and 1.2 | yes (open head) | yes | §§1.1, 1.2 and 1.20 read in full this round; the others by heading and subject |
| 3.19 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes | §2.3 read in full this round; the others by heading and subject |
| 3.19 | DiophantineApproximationAndTranscendence §0.3 | yes (main) | yes | on main; names the pinned declaration, opened at the pin |
| 3.19 | HyperfiniteLengthCategories §2.5 | yes (board design) | yes | board design; heading and subject |
| 4.20 | PressureLawsAndTaggedPackets §§1.9 and 2.3 | yes (open head) | yes | §2.3 read in full this round; the others by heading and subject |
| 4.20 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | heading and subject |
| 4.20 | SimultaneousArithmeticRealization §§3.12 and 3.15 | no text at any head, on main or as a board design | not checkable | the round-1 finding on this supplier, settled by its repair; the family-numbered sections of its filed text (board issue 41546) state what is used |
| 4.20 | InterpolationAtRetainedPlaces §§1.1, 1.3, 2.6 and 2.10 | yes (board design) | yes | board design; §3.14 read, the others by heading and subject |
| 4.21 | PressureLawsAndTaggedPackets §§2.3 and 2.12 | yes (open head) | yes | §2.3 read in full this round; the others by heading and subject |
| 4.21 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | heading and subject |
| 4.21 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes (open head) | yes | §1.2 read in full this round |
| 4.21 | InterpolationAtRetainedPlaces §§1.3, 3.12 and 3.13 | yes (board design) | yes | board design; §3.14 read, the others by heading and subject |
| 4.22 | RestrictionSpacesOfStations §§1.1 and 1.4 | yes (open head) | yes | §§1.1, 1.2 and 1.20 read in full this round; the others by heading and subject |
| 4.22 | RestrictionSpacesOfStationsPartII §1.3 | yes (open head) | yes | §3.13 (booking, bookingNum) read; the others by heading and subject |
| 4.23 | PressureLawsAndTaggedPackets §§2.3 and 2.12 | yes (open head) | yes | §2.3 read in full this round; the others by heading and subject |
| 4.23 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | heading and subject |
| 4.23 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes (open head) | yes | §1.2 read in full this round |
| 4.23 | InterpolationAtRetainedPlaces §§1.3, 2.7, 3.12 and 3.13 | yes (board design) | yes | board design; §3.14 read, the others by heading and subject |
| 4.24 | PressureLawsAndTaggedPackets §§1.7, 2.3 and 2.12 | yes (open head) | yes | §2.3 read in full this round; the others by heading and subject |
| 4.24 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | heading and subject |
| 4.24 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes (open head) | yes | §1.2 read in full this round |
| 4.24 | InterpolationAtRetainedPlaces §§1.3, 2.6, 2.7, 2.11, 3.12 and 3.13 | yes (board design) | yes | board design; §3.14 read, the others by heading and subject |
| 4.25 | PressureLawsAndTaggedPackets §§1.7 and 2.3 | yes (open head) | yes | §2.3 read in full this round; the others by heading and subject |
| 4.25 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | heading and subject |
| 4.25 | InterpolationAtRetainedPlaces §§2.6, 2.11, 3.13 and 5.19 | yes (board design) | yes | board design; §3.14 read, the others by heading and subject |
| 4.26 | PressureLawsAndTaggedPackets §§2.3 and 2.6 | yes (open head) | yes | §2.3 read in full this round; the others by heading and subject |
| 4.26 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | heading and subject |
| 4.26 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes (open head) | yes | §1.2 read in full this round |
| 4.26 | InterpolationAtRetainedPlaces §§1.3, 2.6, 2.9 and 2.10 | yes (board design) | yes | board design; §3.14 read, the others by heading and subject |
| 4.27 | PressureLawsAndTaggedPackets §§2.3, 2.6 and 2.12 | yes (open head) | yes | §2.3 read in full this round; the others by heading and subject |
| 4.27 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | heading and subject |
| 4.27 | InterpolationAtRetainedPlaces §§3.12, 3.13 and 5.19 | yes (board design) | yes | board design; §3.14 read, the others by heading and subject |
| 5.28 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes | §2.3 read in full this round; the others by heading and subject |
| 5.28 | SimultaneousArithmeticRealization §4.17 | no text at any head, on main or as a board design | not checkable | the round-1 finding on this supplier, settled by its repair; the family-numbered sections of its filed text (board issue 41546) state what is used |
| 5.28 | HyperfiniteLengthCategoriesPartII §5.14 | yes (board design) | yes | board design; §5.14(b)–(e) read in full this round |
| 5.29 | RestrictionSpacesOfStations §1.6 | yes (open head) | yes | §§1.1, 1.2 and 1.20 read in full this round; the others by heading and subject |
| 5.29 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes | §3.13 (booking, bookingNum) read; the others by heading and subject |
| 5.29 | HyperfiniteLengthCategoriesPartII §5.14 | yes (board design) | yes | board design; §5.14(b)–(e) read in full this round |
| 5.30 | RestrictionSpacesOfStations §§1.5 and 1.6 | yes (open head) | yes | §§1.1, 1.2 and 1.20 read in full this round; the others by heading and subject |
| 5.30 | RestrictionSpacesOfStationsPartII §§1.1, 1.2 and 1.3 | yes (open head) | yes | §3.13 (booking, bookingNum) read; the others by heading and subject |
| 5.30 | PressureLawsAndTaggedPackets §2.12 | yes (open head) | yes | §2.3 read in full this round; the others by heading and subject |
| 5.30 | HyperfiniteLengthCategoriesPartII §§1.2 and 5.14 | yes (board design) | yes | board design; §5.14(b)–(e) read in full this round |
| 5.30 | InterpolationAtRetainedPlaces §§2.9, 3.12 and 3.13 | yes (board design) | yes | board design; §3.14 read, the others by heading and subject |
| 5.31 | PressureLawsAndTaggedPackets §§2.5, 2.6 and 2.12 | yes (open head) | yes | §2.3 read in full this round; the others by heading and subject |
| 5.31 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | heading and subject |
| 5.31 | SimultaneousArithmeticRealization §4.17 | no text at any head, on main or as a board design | not checkable | the round-1 finding on this supplier, settled by its repair; the family-numbered sections of its filed text (board issue 41546) state what is used |
| 5.32 | RestrictionSpacesOfStations §1.7 | yes (open head) | yes | §§1.1, 1.2 and 1.20 read in full this round; the others by heading and subject |
| 5.32 | PressureLawsAndTaggedPackets §2.5 | yes (open head) | yes | §2.3 read in full this round; the others by heading and subject |
| 5.32 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | heading and subject |
| 5.32 | RestrictionSpacesOfStationsPartIII §§1.2 and 1.6 | yes (open head) | yes | §1.6(d) (sepBill) read; the others by heading and subject |
| 5.32 | RestrictionSpacesOfStationsPartV §§1.5, 3.10, 3.11, 3.12, 3.13 and 3.14 | yes (open head) | yes | heading and subject |
| 5.32 | RestrictionSpacesOfStationsPartII §§1.1, 1.2 and 3.13 | yes (open head) | yes | §3.13 (booking, bookingNum) read; the others by heading and subject |
| 5.32 | InterpolationAtRetainedPlaces §5.19 | yes (board design) | yes | board design; §3.14 read, the others by heading and subject |
| 5.33 | RestrictionSpacesOfStations §1.2 | yes (open head) | yes | §§1.1, 1.2 and 1.20 read in full this round; the others by heading and subject |
| 5.33 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | heading and subject |
| 5.33 | RestrictionSpacesOfStationsPartII §§1.1, 1.2 and 5.19 | yes (open head) | yes | §3.13 (booking, bookingNum) read; the others by heading and subject |
| 5.33 | RestrictionSpacesOfStationsPartIII §2.9 | yes (open head) | yes | §1.6(d) (sepBill) read; the others by heading and subject |
| 5.34 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | heading and subject |
| 5.34 | HyperfiniteLengthCategories §§4.9, 4.10 and 4.11 | yes (board design) | yes | board design; heading and subject |
| 5.34 | HyperfiniteLengthCategoriesPartII §§1.2 and 5.14 | yes (board design) | yes | board design; §5.14(b)–(e) read in full this round |
| 5.36 | PressureLawsAndTaggedPackets §2.5 | yes (open head) | yes | §2.3 read in full this round; the others by heading and subject |
| 5.36 | SimultaneousArithmeticRealization §4.17 | no text at any head, on main or as a board design | not checkable | the round-1 finding on this supplier, settled by its repair; the family-numbered sections of its filed text (board issue 41546) state what is used |

## Checks run

Dependency check:

```text
depcheck: 155 roadmaps, 815 edges, 0 problem(s)
```

Section check (pull-request numbers and commit ids left out):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations; PressureLawsAndTaggedPackets; PressureLawsAndTaggedPacketsPartII; PressureLawsAndTaggedPacketsPartIV; GlobalAndLocalRegisters; SimultaneousFeasibilityOfPrices; ObstructionToMixingPartIII; RestrictionSpacesOfStationsPartII; RestrictionSpacesOfStationsPartIII; PressureLawsAndTaggedPacketsPartIII; PressureLawsAndTaggedPacketsPartXI; RestrictionSpacesOfStationsPartV
sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line. Neither check has a line for SimultaneousArithmeticRealization to compare with.

## Verified sound

- **Lean.** 6 declarations read (5 definitions with real bodies, 1 theorem with `sorry`); table above. True as typed and at the generality of 3.19(a). No `set_option`, no `lemma`, no sorry'd data, one Mathlib module imported, a docstring on each declaration. No Lean build was run in this pass; the elaborated types are the worker's.
- **Targets.** 36 sections read, every statement, route and Check; 32 Checks and 4 convention witnesses recomputed (the rows above give the values), none false, none vacuous: each names the wrong variant it excludes.
- **Library at the pins.** 8 declarations opened again: Mathlib `NumberField.Embeddings.card`, `NumberField.Embeddings.finite_of_norm_le`, `PadicComplex.isAlgClosed`, `PadicComplex.charZero`, `IsGalois.card_aut_eq_finrank`, `NumberField.house`; Tau Ceti `TauCeti.finite_setOf_absMulHeight₁_le` and `TauCeti.mahlerMeasure_eq_absMulHeight₁_pow` (TauCeti/NumberTheory/Height/Absolute.lean). Each exists under the name and file the README gives and states what the README says of it.
- **Supplier citations.** 119 rows above: 106 found and stating what is used, 13 of SimultaneousArithmeticRealization (no text). Read in full this round, to close what round 1 had read by heading only: GlobalAndLocalRegisters §§1.1–1.4, 2.5, 3.7–3.9 and 5.15 (the level 5 and 6 counts of 2.14, the hypotheses of §1.4, the clauses of an input against Runnable of 1.5, frames against 1.3(c)); HyperfiniteLengthCategoriesPartII §§4.12(a) and 5.14(b)–(e) (every comparison of sequences in 1.1, 1.8, 2.10–2.12, 5.28 and 5.30 recomputed from them); RestrictionSpacesOfStations §§1.1, 1.2 and 1.20 with its Lean file; PressureLawsAndTaggedPackets §2.3; PressureLawsAndTaggedPacketsPartXI §1.2; ObstructionToMixingPartIII §6.21; InterpolationAtRetainedPlaces §3.14.
- **Locators.** 11 of 11 manuscript locators found at the printed number and page: OAI26TSF Section 8.2 (p. 171; line 8440), Theorem 8.19 (p. 175; line 8643), Section 15.1.1 (p. 398; line 19872), Theorem 15.1 (p. 399; line 19906), Section 15.1.4 (p. 401; line 20017), the paragraph on the discriminant (p. 412; line 20565); OAI26BSD Definitions 3.29 (pp. 50–51; line 2451) and 3.30 (p. 51; line 2480), Section 3.5.1 (p. 62; line 3054), Definition 3.42 and Proposition 3.43 (p. 63; lines 3067 and 3077). OAI26lib: the one file held, EllipticRank/Ambient/Premises.lean (lines 23–39), states Privileges, Premises and `premises` with the hypotheses and conclusion of 2.13.
- **Ownership.** No other roadmap on main or at an open head states the finiteness 3.19(a) or declares its name (search by object and by name); the five definitions are RestrictionSpacesOfStations' own, in this roadmap's namespace, and the README says so. Soundstage, scenery, playhouse, flyer, Retail, roller, loom: stated nowhere else. Every roadmap named under Downstream consumers is a package on the board, an open pull request or on main.
- **Policy.** The pull request changes only the package folder and its reports; `additions.json` is empty and the text has no gap and no "must provide". No pull-request number, process narrative, machine path or source line number in the README or the Lean file; every section has a locator and a *Needs:* line.
- Filed text: 35 sections compared; departures: none. The theorem of the filed §29 stands unchanged as 5.36, with the reason given there; 1.2(c), 4.22(d), the remark after 4.27(iv), the Checks and the written-out routes are additions and were checked like the rest.

Source independence: 11 passages compared with 3 sources (8 of OAI26TSF and OAI26BSD against 5.35 and 4.27, 3 of OAI26lib against 2.13), none shared beyond titles of sections and forced formulas; largest share OAI26lib, 35 of 51 locators; contents compared with OAI26lib's folders as the README's locators give them: sections correspond to its files, as the filed text arranges them, in the order the *Needs:* lines force (3.16 → 3.17 → 3.18 → 3.19; 4.20 → … → 4.27; 5.28 → 5.29 → 5.30 → 5.36 → 5.31 → 5.33 → 5.34); reported to the human reviewers, not a finding.

Research link: the roadmap states the stage data and the supply for Theorem 15.1 "Interpolation at all retained places" of OpenAI (2026), *Finiteness of Tate–Shafarevich groups*, and the matching construction of OpenAI (2026), *On the Birch and Swinnerton-Dyer Conjecture*; 4.27 is the collection's form of Theorem 8.19 there. Rests on the README Summary and on both texts, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for OAI26TSF, OAI26BSD and OAI26lib, unrefereed preprints and a Lean library of openai/math (read). Field: number theory. No cited author matches the pull request's author. Fit: one of its eighteen supplier roadmaps is on main.

## Not verifiable

- The eleven sections of SimultaneousArithmeticRealization cited in thirteen rows: no roadmap text, no design. Their content was compared only with that roadmap's filed text, which states what is used.
- GlobalAndLocalRegistersPartV §6.16(d), named once under Downstream consumers: that package has a filed text only.
- The library files other than Premises.lean (about fifty under EllipticRank/Ambient, Arrow and Dense): not in the sources cache, so their declaration names and the status "proved in the collection's Lean development" for the sections they carry were not opened. The statuses stay as filed.
- The bodies of the supplier sections marked "heading and subject" in the table.
- Whether `Suggested.lean` elaborates: no build was run in this pass.

## Source issues

- none

## For the human reviewers

- **Dependency.** SimultaneousArithmeticRealization, cited in thirteen sections for the carriers of the headline 2.13, is not on main, not an open pull request, not in `merge-order/ORDER.txt`, and has no accepted design on the board. The round-1 repair left the hold on the port to a maintainer.
- **Licence.** `commonPrice`, `rowHt` and the statement of `finite_setOf_commonPrice_lt` agree by name and statement with openai/math, lean/OAI/NumberTheory (RankCircuits/Square, EllipticRank/Ambient/Menu/Baskets.lean), Apache-2.0 per `sources.toml`; those files were not read here.
- **Licence.** The README's sections correspond to files of that library (Layers 3, 4, 5 to its folders Menu, Supply, Offers), as the filed text of board issue 41809 prescribes.
- **Not tested.** OAI26lib carries 35 of 51 locators; one of its files is held, so wording and statements were compared for 2.13 only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b5d1d34686e404adba1e661939e0336f2fc5f516", "job": "RT-InterpolationAtRetainedPlacesPartII~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x71"} -->
