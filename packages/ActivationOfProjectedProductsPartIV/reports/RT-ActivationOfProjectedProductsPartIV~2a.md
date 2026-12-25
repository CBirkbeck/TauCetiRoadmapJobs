<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45278#issuecomment-8069522773 -->
Red team round 2 pass a (claude) of 7a274c5

Verdict: needs_changes

**Source independence:** 15 passages compared with 2 sources (12 docstrings and structures of OAI26lib in the files behind 1.19, 2.5 and 2.6; 3 passages of OAI26TSF at Definition 8.44 with Theorem 8.45, §8.6.2 and Definition 8.61), none shared; largest share OAI26lib, cited in 18 of 18 sections (OAI26TSF in 9 and in the consumers); contents compared with OAI26lib, a Lean library with no table of contents: its seven folders are spread over four layers and the new section 1.19 draws on a different folder (RankCircuits/Virtual) from the rest of Layer 1: independent.

**Research link:** the bank class, beacons and the radar are the interfaces through which ActivationOfProjectedProductsPartV proves the activation inequality (manuscript counterpart: OAI26TSF Proposition 8.43 with Assumption 8.62), an input of OpenAI's 2026 formal assemblies on zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Tate–Shafarevich groups; rests on the README Summary and OAI26TSF pp. 203–204 and 222, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance and fit for OAI26lib and OAI26TSF (openai/math, 2026, unrefereed; files opened). Field: mathematics (p-adic analysis toward arithmetic). The every-prime, every-beat and every-dimension forms are the roadmap's generalisations of carried statements.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Section 1.19 stands in Layer 1, but its implementing tapes and the routes of (a)–(c) rest on the local worlds, jobs and blocks of 2.5, which needs 1.19

   An implementer who reaches 1.19 in the order the needs lines give cannot define an implementing tape or prove 1.19(a)–(c): the objects they rest on are defined two sections later, in a section that lists 1.19 as a prerequisite. The needs line of 1.19 (line 160) names no section of this roadmap, so the cycle is not visible to a reader or to the tools.

   How I know. 1.19 defines an implementing tape as a sum of "the probe tape prepared for its test followed by its final tap" and adds "The construction is not unfolded here; what is used of it is the Statement below" (line 142). In the library a prepared probe is the certificate `Prep` of RC/Virtual/Probe.lean (OAI26lib, Probe.lean lines 64–71): a physical tape p owning a signal z such that, in every local world W on every alphabet pulled back along a surjection in which the pulled-back test is held, adding the copy of p apart from the tape of W leaves the cost unchanged, and once the copy is on the tape, z is evaluable at every centre with value at the test's centre the projection e_(F,U) of the value of the word (`World.Output`, lines 51–54). That is a statement about local worlds, evaluable signals, the projections of the evaluation algebra and the value of a word, all defined in 2.5 (lines 220–226). The existence proof behind 1.19(a), `prepare` (Probe.lean lines 88–100), builds the probe from a job and its first block, compiled and projected: the jobs and blocks of 2.5 (line 228). The route of 1.19(b) says so itself: "every test of ts already meets its target in the local world (c, t, E)" (line 158), a term of 2.5; and 1.19(a) says "every implementing tape is a physical tape", a term 2.4 defines (line 184). In the other direction, 2.5 uses 1.19 for Passes and endpoint (line 232) and lists it (line 250). Last, the sentence "what is used of it is the Statement below" does not hold: the route of 2.5(c) uses two further facts about implementing tapes, that the presence of one makes every later profile meet the targets and that a second one is then free (`Impl.pass`, `Impl.dup_le`, named on line 247), and neither is among 1.19(a)–(c).

   I tested the dependency on a scratch copy: with "§§2.4 and 2.5" added to the needs line of 1.19 the section check reports `CYCLE: ActivationOfProjectedProductsPartIV.1.19 -> ActivationOfProjectedProductsPartIV.2.5 -> ActivationOfProjectedProductsPartIV.1.19`. So the edge cannot simply be listed; something has to move.

   The smallest repair I can see, in two steps. (1) Break the cycle where it is thinnest. Tests, holding, Valid and Meets over 𝔽 use no local world, and they are all that 1.1(c) needs: they stay in 1.19. Implementing tapes, quotes and statements (a)–(c) move behind the definitions of 2.5 that they use ("Local worlds and taps" to "Jobs, trials and blocks", none of which uses a test, a quote or 2.4 beyond the word physical): either into 2.5, after "Jobs, trials and blocks" and before "Passes, Shines and Amplifies", or into 1.19 together with those definition paragraphs, 2.5 then citing 1.19 for them; the second keeps every id and every needs edge that exists today (2.5 already needs 1.19) and I would take it. (2) Say what a prepared probe is, in the roadmap's words, as the property above (physical; owns its signal; in every pulled-back local world holding the test, free when apart, and once present its signal has the projected value of the word at the centre and stays evaluable), and add to the Statement the two facts 2.5(c) uses: an implementing tape of ts below the tape of a local world makes its profile meet the target of every held test of ts, and a further implementing tape of held tests of ts, apart from the tape, does not raise the cost. Tested on the scratch copy's instance: with the implementing tapes after the local worlds, the needs of the section that holds them are 2.4 and the definitions it follows, and no edge returns to it.

2. **F02** (P2) Five sections state their objects through ActivationOfProjectedProductsPartII §4.14 and keep it off their needs lines, for a reason that no longer holds

   The merge order and the dependency label of the pull request are built from the needs lines, so a supplier that five sections use and none lists is an edge the tools do not see: the roadmap could be cleared to merge before the roadmap that defines its activation problems. The Conventions bullet "Needs lines and Dependencies" (line 41) says the citations stand in the Dependencies paragraphs "and under the supplier contracts; the *Needs:* lines list the other prerequisites", and the needs lines of 3.9, 3.10, 3.11, 3.13 and 4.14 (lines 388, 412, 443, 504, 548) accordingly name no section of that roadmap, although 3.9 opens with "A an activation problem on ι (ActivationOfProjectedProductsPartII §4.14(a))" and a grouping of its clause (c), 3.10(b) is about its boxes, the route of 3.11(d) uses the tangent comparison of its clause (e), 3.13 its ranges and groupings, and the route of 4.14(d) its range and the validity of groupings.

   Both passes of round 1 raised this as a small correction to make "once ActivationOfProjectedProductsPartII has a folder the section check can read", and the repair declined because the citation was then unresolved. That has changed: the roadmap now has an open pull request with its README, and I opened §4.14 at that head: clause (a) has problems and ranges with (p + q)_∗ = 1, clause (c) groupings and their validity with box(c, w) "as in Conventions", clause (d) cites ActivationOfProjectedProductsPartIII §2.18 for chunks and fleets, clause (e) has tangent(c, z) = 2cz − c² and "2|z − c| < |c − c′| gives tangent(c′, z) < tangent(c, z)"; its Conventions define box(c, w) with full widths and take dens(R) from PressureLawsAndTaggedPacketsPartIV §5.10. All as this README uses them. On a scratch copy with "ActivationOfProjectedProductsPartII §4.14" added to the needs line of 3.9 the section check reads the citation at that head and reports 0 findings. The filed text has the citation on the needs lines too: board issue 41538 gives §9 "Needs: Part II §14(a), (c), (d)", §10 "Part II §14(c)", §11 "Part II §14(e)" and §14 "Part II §14(a), (c)"; the package carries them, but in the Dependencies paragraphs only.

   The repair: add `ActivationOfProjectedProductsPartII §4.14` to the needs lines of 3.9, 3.10, 3.11, 3.13 and 4.14, and delete the Conventions bullet "Needs lines and Dependencies", which describes a state of the text that has passed; the second paragraphs of the Dependencies of Layers 3 and 4 can stay as they are, since they say which clause each section uses. ActivationOfProjectedProductsPartII is earlier than this roadmap in the merge order, so the edge points the right way.

**Summary.** Two findings (both P2), two small corrections, no format note. The one finding of round 1 is repaired in substance: tests, validity, Meets, implementing tapes and quotes are now stated over every normed field, and the three statements of the new section 1.19 are the library's. The repair brought a defect of order with it: 1.19 stands in Layer 1, but its implementing tapes and the routes of its three statements rest on the local worlds, jobs and blocks that 2.5 defines, and 2.5 needs 1.19 (S01). The small correction that both passes of round 1 made conditional, and that the repair declined because its condition did not hold, is now due: ActivationOfProjectedProductsPartII has an open pull request, its §4.14 resolves on a needs line, and five sections still keep that supplier off theirs (S02). Every other statement, Check and citation was computed or opened again and stands.

Source independence: 15 passages compared with 2 sources (12 docstrings and structures of OAI26lib in the files behind 1.19, 2.5 and 2.6; 3 passages of OAI26TSF at Definition 8.44 with Theorem 8.45, §8.6.2 and Definition 8.61), none shared; largest share OAI26lib, cited in 18 of 18 sections (OAI26TSF in 9 and in the consumers); contents compared with OAI26lib, a Lean library with no table of contents: its seven folders are spread over four layers and the new section 1.19 draws on a different folder (RankCircuits/Virtual) from the rest of Layer 1: independent.

Research link: the bank class, beacons and the radar are the interfaces through which ActivationOfProjectedProductsPartV proves the activation inequality (manuscript counterpart: OAI26TSF Proposition 8.43 with Assumption 8.62), an input of OpenAI's 2026 formal assemblies on zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Tate–Shafarevich groups; rests on the README Summary and OAI26TSF pp. 203–204 and 222, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance and fit for OAI26lib and OAI26TSF (openai/math, 2026, unrefereed; files opened). Field: mathematics (p-adic analysis toward arithmetic). The every-prime, every-beat and every-dimension forms are the roadmap's generalisations of carried statements.

## Earlier findings, one by one

- **Round 1, pass b, F01 (P2): the bank inequality is stated over every normed field while its tests, readouts and quotes are defined over ℂ_p only. Repaired, and the repair introduces S01.** 1.1(c) now reads "Let 𝔽 be a normed field, α a finite nonempty set and f_i : α → 𝔽 (i ∈ I). Full(L, f) is the finite multiset of the tests over 𝔽 …" (line 61), and the new 1.19 states tests, Valid, Meets, implementing tapes and quotes for "a normed field, K a field, v : K → 𝔽 a ring map" (line 140). I compared it with the library: `ATest`, `Meets`, `ATest.Held` and `Valid` in RC/Spectrum/Test.lean take a coefficient type L (OAI26lib, Test.lean lines 92–135); `Impl`, `implement_fresh`, `Impl.physical`, `Impl.mono`, `Impl.dup_le`, `Impl.dup`, `Impl.uniq_disj`, `Impl.uniq` (Implement.lean lines 29–152) and `quote`, `Impl.quote`, `quote_lower` (Quote.lean lines 49–76) are stated for `[NormedField L] [Field K] (v : K →+* L)`; 1.19(a), (b), (c) are `implement_fresh` with `Impl.physical`, `Impl.uniq` and `quote_lower`, with the hypothesis Valid where the library has it. The repair's reason for leaving out the upper bound and the fee of a held test holds: `quote_test` and `quote_upper` take `Integral v` (Quote.lean lines 60 and 78). The instance of round 1 (a normed field of characteristic p) now gives Full, Ask, Valid and the endpoints a meaning. What the repair did not see is where 1.19 stands in the order: S01.
- **Round 1, pass a, C01 and pass b, C03: five sections use ActivationOfProjectedProductsPartII §4.14 and do not list it on their needs lines. Not repaired; the repair's reason no longer holds.** The repair answered that the condition both passes named ("once that roadmap has a folder the section check can read") did not hold. It holds at this head: S02.
- **Round 1, pass a, C02: the Check of 1.2 needs 2 ≠ 0. Repaired.** "which differs from (x₁ + x₂)² at x = (1, 1) in A = ℤ" (line 108): 2 ≠ 4 in ℤ.
- **Round 1, pass a, C03 and pass b, C02: infinite mass is no reason why {p_∗ > 0} is not a momentum cell. Repaired.** "a cell that does not contain 0 avoids a neighbourhood of 0 (PressureLawsAndTaggedPackets §1.1), and {p_∗ > 0} meets every neighbourhood of 0 … Its Λ-mass is infinite, as is that of the cell Mom, so the mass alone does not tell cells from other sets" (line 421). True: Λ has the density 1/r² on both half-lines when ι is empty.
- **Round 1, pass a, C04 and pass b, N01: the Lean file presents 3.12(c) as a headline. Repaired.** The module docstring now says "None of the roadmap's headline theorems is statable at the pins … the file states, with `sorry`, the one step of their proofs that is statable there", and the Conventions bullet says the same (line 47). The declaration is unchanged.
- **Round 1, pass b, C01: 4.14(d) gave Ready only for the beat log 2/8 while 4.17(f) uses it at every beat. Repaired.** "If B is good at some beat b (3.13(c)), then for every coast C: Ready(C, d) holds for all small d > 0; for every d > 0, J fits the desk … with threshold 2b, which is desk(d) when B is good (b = log 2/8)" (line 541). I reran the route with q = δ = 10⁻⁶ and no beat clause: s = p_∗ + p′_∗ + 2d ∈ (1 + 10q, 2 − 10q + 2qδ), p′_∗ ≥ s(1 − q)δ − d > (1 + 8q − 10q²)δ > δ, p′_∗ < (2 − 10q + 2qδ)(1 + q)δ < 2δ, p_∗ ∈ (1 + 10q − 2δ, 2 − 10q − δ) ⊂ (1, 2). The fit at threshold 2b uses h_k ≤ 2b and the cover clause only. The filed form (good B, desk(d)) is the case b = log 2/8 and is said so. A residue of the same point is C01 below.
- **Round 1, pass a, N01 and pass b, N02: two roadmaps named as if they could be read. Repaired.** "the planned ActivationOfProjectedProducts", "the planned SimultaneousArithmeticRealizationPartV" (lines 35 and 43); both are still filed targets on the board with no text.
- **Round 1, pass a, N02: a Check of 2.8 repeats a supplier's Check. Repaired.** It now cites "PressureLawsAndTaggedPacketsPartIII §1.3, Checks" and keeps its own clause on the two laws of a hydro engine (line 359).
- **Round 1, pass b, N03: the merge order lists the consumer ActivationOfProjectedProductsPartV before this roadmap. Unchanged, and not this package's to change**; it is under the human reviewers below.

No repair made a stated result false. The one new error is S01.

## C01 — 4.16 defines In, the toll and Radar for every beacon, and depth(i) is defined only when δ > 0

4.16 opens "Let B be a beacon for (A, a), C a coast of B" (line 589) and then uses depth(i) in In and in toll(B) = Σ_i depth(i)·log 2·mass(color i). 4.14(c) defines depth(i) = 2·beat/minima(i) "For B good at some beat …, so that δ > 0" (line 539): for a beacon whose tint has δ = 0 a Y-wire has minima 0 and depth is 2·beat/0. Nothing asserted is affected, since 4.17 and 4.18 assume a good beacon, but the statement Radar(H, v, C) is written for objects that need not exist. It would be enough to open 4.16 with "Let B be a beacon for (A, a) that is good at some beat" (4.16(a) already takes its depths dep(i) > 0 as data and needs only minima(i) > 0 for band_p).

## C02 — The Conventions count three definitions that involve a choice; the quote at a pair that is not valid is a fourth

The bullet "Choices" (line 42) lists the naming, the retraction and the interior slopes. 1.19 defines quote_E(c, ts) as "E(c, t) … for an implementing tape t of ts" and proves in (b) that the value does not depend on t when Valid(c, ts); without validity it does depend on t (the library takes a chosen tape: `quote` in RC/Virtual/Quote.lean). Every statement uses quotes under Valid only (Amplifies, 2.6(e), 2.7(f), 2.8(a)), so nothing fails; the bullet would be complete with a fourth item, or 1.19 could define the quote for valid pairs only.

## Citations of other roadmaps in the sections the repair changed

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.19 | PressureLawsAndTaggedPackets §1.1 | yes | yes | frames, cells, slabs |
| 1.19 | PressureLawsAndTaggedPacketsPartII §§1.2 and 1.5 | yes | yes | holding of f : α → B for any set B; engines over a set of rows at v : K → L for a field K and a normed field L, with the law mono_tap |
| 1.19 | PressureLawsAndTaggedPacketsPartIII §§1.1, 1.2 and 1.3 | yes | yes | words on α over every normed field (1.1); tests, Valid, Meets over ℂ_p (1.2(a)); implementing tapes and quotes over ℂ_p "as the library has them", with the same sentence on the probe tape (1.3); its scope says this roadmap "is to state the local worlds" and that probe tapes are not stated there (S01) |
| 1.19 | ActivationOfProjectedProductsPartIII §3.15 | yes | yes | engines over the rows R(S, L) of its Conventions, L any normed field |
| 1.1 | ActivationOfProjectedProductsPartIII §2.18; PressureLawsAndTaggedPackets §§1.1 and 1.2; PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.3; PressureLawsAndTaggedPacketsPartIII §1.2 | yes | yes | unchanged since round 1; (d) stays at ℂ_p, where §1.2(b) has arenas |
| 2.5 | ActivationOfProjectedProductsPartIII §§2.18 and 3.15; PressureLawsAndTaggedPacketsPartV §2.3; PressureLawsAndTaggedPackets §1.3; PressureLawsAndTaggedPacketsPartII §§1.2 and 1.5; PressureLawsAndTaggedPacketsPartIII §1.1 | yes | yes | tests and quotes now come from 1.19 |
| 2.6 | ActivationOfProjectedProductsPartIII §3.15 | yes | yes | (a): a cage on every family of windows |
| 2.8 | ActivationOfProjectedProductsPartIII §3.16; PressureLawsAndTaggedPacketsPartII §§1.4, 1.13, 2.7, 2.9, 3.10 and 3.11; PressureLawsAndTaggedPacketsPartIII §1.3; ArithmeticTensorProductFormulaPartX §2.5 | yes | yes | §1.3 "Quotes are bounded" gives the real, bounded quotes that route (a) uses at ℂ_p |
| 3.9, 3.10, 3.11, 3.13, 4.14 (Dependencies paragraphs) | ActivationOfProjectedProductsPartII §4.14 | yes, at the head of its open pull request | yes | (a), (c), (d), (e) and the boxes of its Conventions, as quoted in S02 |
| 1.3 | ArithmeticTensorProductFormulaPartII §1.4 | yes | yes | (d): Λ({‖x‖ > s}) finite and Λ absolutely continuous, used for the finite mass of a glass away from 0 |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes | (c): Λ has the density c/‖p‖^(d+2), so hyperplanes are Λ-null |
| 2.4 | ActivationOfProjectedProductsPartIII §3.15 | yes | yes | fences, engines and their reaches over the rows R(S, L) |
| 2.4 | PressureLawsAndTaggedPacketsPartII §§1.2 and 1.5 | yes | yes | holding (1.2) and engines with the law mono_tap (1.5), as in the row of 1.19 |
| 3.9 | ActivationOfProjectedProductsPartIII §2.18 | yes | yes | the rows and windows that tints and spots are taken on |
| 3.9 | PressureLawsAndTaggedPackets §§1.1 and 1.2 | yes | yes | frames, cells and cuts (1.1); Λ and Λ(a·U) = Λ(U)/a (1.2) |
| 3.9 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes | Mom, dir, slope, sectors, cone(K), faces, angular and mass(K); (f) has the chart with its frame that the Conventions name |
| 3.10 | PressureLawsAndTaggedPackets §1.1 | yes | yes | cells as finite intersections of cuts, used for {\|f − c\| < r} |
| 3.10 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes | (a): cone(K) closed and convex, its interior cut out by the strict face inequalities, boxes and rectangles are sectors |
| 3.11 | ArithmeticTensorProductFormulaPartII §1.4 | yes | yes | (c): the image of Λ under p ↦ a·p is a·Λ; (d): finite mass of {‖p‖ > a} |
| 3.11 | PressureLawsAndTaggedPackets §1.1 | yes | yes | cells and their dilates |
| 3.13 | ActivationOfProjectedProductsPartIII §2.18 | yes | yes | as for 3.9 |
| 3.13 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes | sectors, cones and mass(K), with (a) and (b) (0 < mass(K) ≤ 1) |
| 4.14 | ArithmeticTensorProductFormulaPartII §1.4 | yes | yes | (d): Λ(slab(b)) finite, the slab lying in {‖p‖ > a_b} |
| 4.14 | PressureLawsAndTaggedPackets §1.2 | yes | yes | Λ of a slab, 1/a_b − 1/b_b, and its Check at the band (1, 2) |
| 4.14 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes | (a): cone(K) closed, face inequalities; (c): the polar formula for Λ; its Check mass([−1, 1]) = 1/√2 |
| 4.15 | PressureLawsAndTaggedPackets §§1.4, 1.5 and 2.1 | yes | yes | W(A), ghost, D, Deep_k, e^W and wval (1.4); worlds, Hit and labels (1.5); the world rules (2.1) |
| 4.15 | PressureLawsAndTaggedPacketsPartII §§1.1 and 1.2 | yes | yes | as in the row of 1.1 |
| 4.15 | PressureLawsAndTaggedPacketsPartIII §§1.1, 1.2 and 2.4 | yes | yes | words and tests (1.1, 1.2); 2.4(b), (c): heads and Deep_k(h, x) read on ghost_0 of the heads, for A as in its opening line |
| 4.16 | PressureLawsAndTaggedPacketsPartII §§1.2 and 1.3 | yes | yes | holding (1.2) and the section 1.3 already checked for 1.1 |
| 4.17 | PressureLawsAndTaggedPackets §2.1 | yes | yes | the world rules (i)–(iv) and the tag rule, which WAPI conjoins |
| 4.17 | PressureLawsAndTaggedPacketsPartIII §1.2 | yes | yes | tests, Valid and Meets at ℂ_p, where the radar is stated |
| 4.18 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes | yes | (d): WAPI holds, with no hypothesis |
| 4.18 | ArithmeticTensorProductFormulaPartX §§3.3 and 4.2 | yes | yes | 3.3(iii): the star scene is a scene; 4.2(a), (a′): it has modular prices, the hypothesis of 2.8(b) |

## The dependency and section checks

    depcheck: 133 roadmaps, 639 edges, 0 problem(s)

    sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The section check read the citations of roadmaps not on main at the heads of the open pull requests that add them: ActivationOfProjectedProductsPartIII, PressureLawsAndTaggedPackets and its Parts II, III, IV and V, ArithmeticTensorProductFormulaPartII and ArithmeticTensorProductFormulaPartX. No UPWARD, CYCLE, UNRESOLVED or HELD line on the README as it stands. Both checks are clean because the two edges of S01 and S02 are not on the needs lines; the two scratch copies described there show what the check says when they are.

## The adversarial pass

One Lean declaration: `exists_one_le_linearMap_of_isCompact_lexPos`, Layer 3, no section, no `variable`, no instance argument; elaborated type `∀ (n : ℕ) {K : Set (Fin n → ℝ)}, IsCompact K → (∀ x ∈ K, toLex 0 < toLex x) → ∃ f, ∀ x ∈ K, 1 ≤ f x`, which is 3.12(c). Eighteen sections with their bold targets.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| `exists_one_le_linearMap_of_isCompact_lexPos` (3.12(c)) | n = 0; n = 2 with a point (0, m) on the boundary piece | n = 0: `toLex 0 < toLex 0` false, K = ∅, f = 0; n = 2: β = 2/m gives β·x₂ ≥ 2 > 1 where x₁ = 0, so {βx₂ ≤ 1} is a compact set on which x₁ > 0 and α = max((1 − βx₂)/x₁) + 1 serves | true as typed | none |
| 1.19(a) | ts = ∅, D arbitrary finite | the empty tape, no variables | true; its proof needs the jobs and blocks of 2.5 | S01 |
| 1.19(b), (c) | ts = ∅; E ≡ +∞; c not valid | the only implementing tape of ∅ is empty (0 + 0), quote = E(c, empty); ∞ ≤ ∞; no claim without Valid, and the value then depends on the tape | true | C02 |
| 1.19, does (a)–(c) fix the object | the wrong model "every implementing tape is empty" | (a): the empty tape avoids every D and is physical; (b): one tape, one value; (c): equality; the Check: quote(c, ∅) = E(c, empty tape). Every quote is then E(c, empty tape), whatever the tests | (a)–(c) and the Check do not tell this model from the library's; the definition carries the content | S01 |
| 1.1(c) over 𝔽 | I = ∅; 𝔽 = ℝ | Full = ∅, song_j the empty sum; validity is holding only | true | none |
| 2.4(a) | the command w with t = b + w | Keeps(b, b + w) from the monotone clause, as used(b + w) ∖ used(b) = ∅; forward through Keeps, since used(w) ⊆ used(b) | true | none |
| 2.6(a)–(d) against the library | Tune, Sound, Rig fields | Tune = (diff ≥ d(L), tone ≥ a, note ≥ n); Sound = (old ≥ 0, tone ≥ 0, sw_s = Σ tone); Rig has finite, sound, three dials, ask, full, finish with d ≥ 1 and k ≥ 0 | as the README | none |
| 2.6(a) | renaming φ = index from fine pieces to I | has(j; s, t) = edge(j; tag s, tag t) = edge(j; tag(index σ), tag(index τ)), so 1.2(a)(i) applies and chord(share) = trem_has | true | none |
| 2.7(d) | d′ ≥ 1, glass masses | p + Σ_s d′·mass(D(s)) + payoff ≤ x + Σ_σ d′·mass(span σ) ≤ x + Σ_s d′·mass(D(s)), masses finite | true | none |
| 2.7(e) | d(L) = 1, h = 1, δ = 1/8, a = 1, b = 2, q + cap = 10, p = 2 | (h + 2b − 2δ)/2 = 2.375; (2.375 + 4 − 2 − 0.125)/2 = 2.125 = 2d′ + h/4 − δ; (10 + 3·2)/4 = 4 | true | none |
| 2.5(c) against the library | Amplifies, lift | finite; start under Valid(c, ts + qs); finish with Wet, rates below masses, a ≥ 1, h ≥ 0; lift gives a rehearsal with word w, centre 0 and a large set of blocks | as the README | none |
| 2.5(a), (b) against the library | Dial, Reach.buy | a dial is a signal owned by b, fences with region in U, one with negative level, guarded in every W_u; the charge a·mass(U) needs U a window, a ≥ 0 and val ≥ 0 above b | as the README | none |
| 3.11(b) | general | c_i + c_k < 1/10 against c_i, c_k ≥ 1 | true | none |
| 3.11(d) at w = 0 | X-bracket | 2(c_i − c_k)·χ(p) = 0 once i = k by (b); Y-bracket by 2·c_j·h/2 < c_j(1 + 20q)h | true | none |
| 4.14(d) at a beat b | q = δ = 10⁻⁶; b = log 3/18 | the bounds in the entry on C01 of pass b above; threshold 2b = 0.122068 ≥ h_k | true | none |
| 4.16 depth and toll | δ = 0 | depth of a Y-wire = 2·beat/0 | defined for δ > 0 only | C01 |
| 4.16(a) admissible beats | p = 13, 17; derivative | 2.252728 ≤ 2.564949; 2.945876 > 2.833213; log 2/4 − 1/p > 0 for p > 5.77 | true | none |
| 4.17, the Theorem | cap + fees | Σ 2·beat·mass + Σ(−2·beat·mass + depth·moment + d) = Σ(depth·moment + d) → toll | true | none |
| 4.17(f) step (c) | p = 3 | chord − air − Σ echo ∈ 3ℤ, norm ≤ 1/3; h_k ≤ 2b ≤ log 3/3 < log 3 | true | none |
| 4.17 Checks | X-wire at 2; p = 3 | (log 2)²/4 = 0.120113; log 3/18 = 0.061034, 9b = 0.549306 | true | none |

Headline theorems: the bank inequality at one engine 2.7(f), banks from scenes 2.8(b), the shine theorem 3.13(b) and (d), the radar 4.17, 4.17(f) and 4.18. None is statable at the pins (scenes, configurations, engines, arenas, activation problems and charts are carriers of other roadmaps), and the module docstring names each with what it lacks. The one declaration is a step, said to be one, not provable by one tactic or one library lemma, and stated nowhere in the pinned Mathlib or Tau Ceti. No sorry'd data, no `set_option`, `theorem` only, four Mathlib imports.

## Verified sound

- Declarations read: 1 of 1. Targets read: 18 sections of 18, every clause, route, Check, contract and convention; the 32 places the repair changed were read against the round-1 text.
- Locators verified: the 19 declaration names of the new Locators line of 1.19 and the five added to the route of 2.5(c), each in its file at the commit; the definitions behind 2.5 and 2.6 (Chorus/Dial.lean, Chorus/Lift.lean, Bank/Reel.lean, Bank/Tune.lean, Bank/Rig.lean, the fences of RC/Virtual), which round 1 pass a had not opened, compared field by field; OAI26TSF Proposition 8.43 (p. 203), Definition 8.44 and Theorem 8.45 (p. 204), §8.6.2 with s = log(p)/(2p²) (p. 207), the copy distance sp/a (p. 212), Definition 8.61 and Assumption 8.62 (p. 222).
- Checks tested: 39 read; the new Check of 1.19 and 11 others recomputed (table above); none false. The Check of 1.19 separates the variant it names; it does not separate the empty model, which is part of S01.
- Sibling citations checked: the 33 rows above, every cited section opened at its head; ActivationOfProjectedProductsPartII §§4.14 and 4.15 opened at the head of its open pull request.
- Ownership: among the open roadmaps and those on main, only PressureLawsAndTaggedPacketsPartIII states implementing tapes and quotes, over ℂ_p, and it leaves the local worlds to this roadmap; no other roadmap declares the Lean name.
- Policy: the pull request changes only the package folder; no addition, no gap, no pull-request number, process narrative, machine path, `lemma`, `set_option` or extraction line number in the README, the Lean file or the manifest.
- Filed text: 17 sections compared (their needs lines and statuses all, the statements of §§1, 5 and 14, which the repair touched, in full; the other statements are unchanged since round 1, where both passes compared them); departures: none. The rows "corrected" by F01 of round 1 pass b (§1(c) and the citations of §5) match that finding; the filed §14(c) and (d) stay as the case b = log 2/8. S02 concerns where four filed citations stand, not whether they are carried.

## Not verifiable

- "Proved in the collection's Lean development": the library was read as text, not built.
- The library files behind 2.5 other than Dial, Lift, Probe, Implement, Quote and the fences (Build, Slots, Flash, Tests beyond two names, Evaluation, Project, Execute, Multiply, Value, Pull, Block) were not reopened; the statements 2.5(c) on played voices were checked for consistency with 2.6 and 2.7 only.
- ActivationOfProjectedProductsPartII was read at the head of its open pull request; its §4.14 can still change before it reaches main.

## Source issues

- none

## For the human reviewers

- **Merge order.** `merge-order/ORDER.txt` lists ActivationOfProjectedProductsPartV before this roadmap, and that roadmap's needs lines cite sections of this one; the direction check reports no problem. The order is the board's to set.
- **Licence.** Both sources are in the repository openai/math under Apache-2.0, machine-written and unrefereed (`sources.toml`, both entries). The one Lean declaration has no counterpart of the same name or binders there (AX/Prism/Height.lean treats ℝ × ℝ × ℝ).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "7a274c5c82abc8fc158c368e7bcb7b7843790f4a", "job": "RT-ActivationOfProjectedProductsPartIV~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
