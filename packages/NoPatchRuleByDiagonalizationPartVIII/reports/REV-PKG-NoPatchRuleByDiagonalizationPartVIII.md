<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43085#issuecomment-7963281031 -->
Review (claude) of 2aeddcb

Verdict: needs_changes

**Source independence:** 12 passages compared with 1 source (the docstrings and headers of Well, Ready, overhead, the header of GrammarReset.lean, Clip and the header of Clip.lean, the Params constants, allowance, Correct, the compression property, Plan and Stage, against 1.1, 1.2, 1.3, the opening of Layer 2, 4.1, the title of Layer 4, 5.1, 6.1, 6.4, 13.2, 10.1 and 11.1, and the docstrings of `Kit.Well` and `overhead` in the Lean file); the longest shared run is four words, in the title of Layer 4; largest share OAI26lib, 44 of 44 locators; contents compared with the section headings of its four main files (fifteen headed runs against fourteen layers): independent (Layer 1 joins the two ends of GrammarReset.lean, Layer 0 comes from another file, Layers 5, 6 and 7 each join two headed runs, and the numbering is the filed text's).

**Research link:** 13.1 is the step from the patch rule to compression in the diagonal argument of the OpenAI Math Release formal library (OpenAI, 2026), whose final statement no_patch applies it; the failure of the patch rule feeds that collection's statements on divisor classes on surfaces over finite fields and on Ш over function fields. Rests on the README's Summary and OAI26lib (NoPatch.lean, read).

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and fit for OAI26lib (openai/math at 25d68c0, unrefereed Lean; 13.1 is its PatchImpliesCompression.stepFlavor, read). Field: mathematics (combinatorics of maps and exact counting). No cited author is the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The citations of NoPatchRuleByDiagonalizationPartVII on the Needs lines are written without the section sign, so no supplier edge to Part VII is read, and with the sign none of them resolves

   The calculus this roadmap runs on (projections, refinements, the four-port recoding, trimming, cut decks, descriptors, exhibits, catalogs, the expanded deck, the bijection of choices) is all taken from NoPatchRuleByDiagonalizationPartVII. Twenty Needs lines and the matching Dependencies paragraphs cite it, 116 times in all, in the form `NoPatchRuleByDiagonalizationPartVII 9.1` (first on the Needs line of 1.2, line 95; then 1.4, 1.5, 2.1, 2.2, 3.1, 6.1, 6.3, 6.4, 7.1–7.5, 9.1–9.4, 11.3, 11.4). The form was chosen because the signed form fails: the checks then read nothing for Part VII, and the merge order, which is built from those lines, places this roadmap directly after NoPatchRuleByDiagonalizationPartII, with no Part VII before it. A reader of the ported roadmap, and the scheduler, would take Layers 1–11 to rest only on the base roadmap, Part II and PlanarPricesInPositiveCharacteristic, which is false for every layer from 1 on.

   How I know. I ran the check of the Needs lines on the README as it stands: it reads the citations of NoPatchRuleByDiagonalization, PlanarPricesInPositiveCharacteristic and NoPatchRuleByDiagonalizationPartII against their open heads and reports nothing, and Part VII does not appear in its output at all. On a copy in which only the sign is restored (`NoPatchRuleByDiagonalizationPartVII §9.1`, and so on) the same check reports 58 lines of the shape "NoPatchRuleByDiagonalizationPartVII §9.1: no roadmap has that name". Part VII is not on main, not among the open roadmap pull requests, and not a line of the merge order (which holds the base roadmap and Parts II, VIII, IV, V, VI); on the board it is a design under review that has not been accepted. The ids of this roadmap that coincide with the cited ones (1.1, 2.1, 2.2, 2.4, 3.1–3.3, 4.1–4.3, 5.1, 5.2, 7.1, 8.1, 8.2, 9.1–9.3, 11.1–11.4, 12.1–12.3, 13.1, 13.2 all exist here too) are exactly the case in which a citation without a sign is ambiguous.

   The mathematics of the dependence is not in doubt: I read the cited sections in the Part VII design as it stands on the board (head 795e3b0), and each states what is used here (the table of citations below). What fails is the standing of the supplier, not its content.

   The smallest change: write every one of these citations with the sign, `NoPatchRuleByDiagonalizationPartVII §9.1` for one section and `§§` for a list, on the Needs lines and in the Dependencies paragraphs, as the README already does for the other three roadmaps. That change resolves only once Part VII is a roadmap the checks can read and stands before this one in the merge order; until then the package cannot be ported as it is, and the one alternative inside this folder, stating Part VII's calculus here, would plan another roadmap's work a second time and is not what I ask for. If the fix round cannot act on this, the sequencing is a human's decision; it is listed for them at the end.

**Summary.** The package needs changes, for one reason that is not about its mathematics: twenty Needs lines cite NoPatchRuleByDiagonalizationPartVII without the section sign, so the tools read no supplier edge to it, and with the sign every one of those citations is unresolved, because Part VII is neither on main, nor an open roadmap pull request, nor in the merge order. Everything else I checked is sound: the fifteen sampled sections agree with the declarations of the formal library they cite, every value I recomputed holds, `Suggested.lean` elaborates with `sorry` as its only warning, and none of its seven theorems is padding. One finding, one small correction, no format note.

## C01 — The supplier contracts list NoPatchRuleByDiagonalizationPartIII as a supplier, while nothing here rests on it and it is in the same state as the parts the README calls planned

The contracts have a subsection "From TauCetiRoadmap.NoPatchRuleByDiagonalizationPartIII" (line 1000), and the Comparison of 13.1 and the Check of 12.1 name its §§2.4, 3.4 and 7.4 as where the classes "are closed". Part III is, like Parts IX and X, which the README calls "the planned", a design on the board that is not accepted and not in the merge order. The README itself says no statement rests on it, and the one fact taken from it, the separator constant `1025^(32768a)·(8a + 1)`, is recorded by PlanarPricesInPositiveCharacteristic §2.2(e), which I read at its open head. A reader of the contracts would take Part III for a supplier that exists.

The citations are filed and should stay. It would be enough to say "the planned NoPatchRuleByDiagonalizationPartIII" where it is named, as for Parts IX and X, and to say in the contracts subsection that the constant used in the Check of 12.1 is the one PlanarPricesInPositiveCharacteristic §2.2(e) records. The same word would suit Part VII in the Summary and the Conventions for as long as R01 stands.

## Verified sound

**Principles.** No route-specific shortcut: 0.1 is for every alphabet, Layers 1–9 over any set of coordinates, 13.2 for every t. Nothing of another roadmap is planned again: readings, nearness, scales, port maps, kits, gates, compressions and the classes are cited at the base roadmap, the calculus of records at Part VII, windows at Part II. No algorithm, no `set_option`, no `sorry` in a definition, no machine path, no pull-request number, no gap token and no "must provide" line in the five files. The one planned supplier statement (environment sockets) is stated here as 0.1 with the sentence naming NoPatchRuleByDiagonalization, Layer 3, as where it belongs, which is the rule for a supplier that is still a pull request; the record of additions has that one entry and no unit file.

**Sources: the seeded sample.** All fifteen sections read against the library at commit 25d68c0, file by file. `OAI26lib line N` is a line of the extraction of GrammarStep.lean, the file the manifest records; the other files are named with their declarations.

| section | declarations read | agrees |
| --- | --- | --- |
| 1.3 | GrammarReset.lean: overhead, overhead_mono | yes: `(label·(label·4)^4 + 2)^K`, label = `(n+1)·2(K+1)(2Z+1)^d·(2n+2)^1000·(n+2)^e`; monotone in n, Z, d |
| 1.5 | GrammarReset.lean: Well.card, size_le_volume (q > 0), volume_proj, bill_proj, Budgeted.of_proj, Budgeted.on_deck (product of weights ≠ 0), card_le_terms, Ready.count (q, K, w > 0; Σb ≤ N; `2^(2wN)`), Well.tiny_trim (`(K+1)w + 3 ≤ width`, `Z ≤ 2^height`); GrammarSpec.lean: Tiny | yes, all six clauses |
| 2.2 | GrammarReset.lean: Reset.realize, pass, sound (V finite, nonempty, at most one terminal 0; five conclusions), unique_lift (panel, card ≤ n, ∃!), deck, states, footprint (b ≤ n), ready | yes |
| 4.3 | Clip.lean: Clip, clip_prod (B, w > 0; `8B(C+2) ≤ L`; d ≤ 0; card I ≤ N; three bounds `2^(Cw)`; `err(CwN)`); Near.lean: Near, err | yes |
| 5.1 | GrammarExpand.lean: Params, patchBits, rate, q, damage, B, F, C, L, H, bits, low, high, depth, ML, LH | yes: every constant; low is `2e ≤ −L·2w`, high is `2BL·2w ≤ e` |
| 6.2 | PatchSpec.lean: Piece, Piece.Bounds, CanExpand, PatchRule; GrammarExpand.lean: CanPatch | yes: s > 0, at most `2^(2w)` pieces, the four bounds |
| 6.4 | GrammarExpand.lean: Correct (five fields), catalog | yes |
| 7.1 | GrammarExpand.lean: Correct.size, with the open-lift class | yes: `12·n` |
| 7.4 | GrammarExpand.lean: Correct.well (`12K ≤ w`, `buffer w ≤ Z`; well at `(K, 4096w, (K+2)Z, 12n)`), buffer | yes |
| 8.2 | GrammarExpand.lean: joint_shrink | yes, every hypothesis, w > 0 included |
| 10.2 | OAI26lib lines 305–340 (width_mono, start_width, area_mono, cap_mono, dim_mono, quota_anti, quota_pos, quota_step, quota_end) and 348–383 (quota_drop, quota_start, terminals_le_quota, basic_width, buffer_le_cap, labels_ok, depth_ok) | yes |
| 11.1 | OAI26lib lines 402–416 (Stage) | yes: the predicate is true at r = 0 and `−D ≤ v` otherwise |
| 12.1 | OAI26lib lines 289–301 (Plan, eleven fields in the README's order) and 680–682 (plan) | yes |
| 13.1 | OAI26lib lines 709–725 (stepFlavor, assemblyStep, the four classes as instance arguments); GrammarSpec.lean: Compression, HasCompression, PatchImpliesCompression; NoPatch.lean: no_patch | yes |
| 13.2 | OAI26lib line 709; GrammarSpec.lean: HasCompression (the hypothesis `100 ≤ t` is the only place t is bounded) | yes |

The author flagged no locator as unverified. No text was unreadable.

**Adversarial pass.** Values computed here, in exact integers or rationals.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.1 and its Lean form | the partner (v′, i′) of (v, i); a stub; sockets without ports | socket at the partner is `((c_v′, i′), E_v′(i′))`, its reverse condition gives `E_v(i) = (c_v′, i′)` and the same at the partner; at a stub `E_v(i) = (c_v, i)`; without ports the four-stub vertex and the map pairing ports 0, 1 both realise `(λ, λ)` four times | iff holds in both directions; ports needed | none |
| 1.3 | (1, 0, 0, 0, 0); K = 0; monotonicity at (1,1,1,1,1) ≤ (1,1,2,1,1) ≤ (1,1,2,2,2) | ℓ = `2^1002`, overhead = `2^5018 + 2` exactly; overhead(0, 3, 5, 7, 2) = 1; both inequalities true | Checks true | none |
| 1.5 | (v): N = 0; the exponent; (iv): the one-record deck of the Check | I empty, 1 = `2^0`; `(2^w)^(N + #I) ≤ 2^(2wN)` as #I ≤ N; the full-kit socket `((2,0),(2,1))` has no reverse, so no configuration lies over {r}, volume₁({r}) = 1 > 0 | holds; nonzero weight needed | none |
| 2.2 | the Check "at most one root"; label count | two copies of the tile on two vertices with stubs: sockets `((λ,i),(λ,i))` self-reverse, realised, not connected; labels ≤ `(b+1)·2(K+1)(2Z+1)^#Δ·(A+b+2)^1000·(A+2)^σ ≤ ℓ` as b ≤ A | holds | none |
| 2.3 and `reset` | hypotheses against the library's reset; satisfiability | well, w ≥ 4, b ≤ A, a scheme of ≤ `(A+2)^σ` letters, overhead ≤ `2^w`; overhead ≥ `2^5018 + 2` at K ≥ 1 forces w ≥ 5019, satisfiable | not vacuous | none |
| 4.2 | 40,000 random instances satisfying Clip (B ≤ 3, 1 ≤ L ≤ 6, 1 ≤ w ≤ 3, N ≤ 5, e ≥ −Lw); I = {1}, N = B = L = w = 1, d = 0, e = −5 | 0 failures of either conclusion; −5 < −2 | holds; e ≥ −Lw needed | none |
| 4.3 and `clip_dyadic` | 6,000 random instances (B, C ∈ {1, 2}, w = 1, L ∈ {8B(C+2), 8B(C+2)+3}, N ≤ 3, d down to −LwN − 2, exponents from −3L to 3); I empty; C = 0; B = C = 2, L = 2, x = 3/2 | 0 failures modulo 2, 2,927 kept and 2,439 dropped terms; I empty: `2^d` against 1 (d = 0) or 0 (d < 0), within err(0) = 1; C = 0: err = 1, trivially near; L = 2: distance 1/2 > 1/4 | holds; `8B(C+2) ≤ L` needed | none |
| 4.4 and `clip_expands` | modulo m with d = 0 and d < 0; 4·5 modulo 3 | d = 0: every tuple kept (no index low as Lw ≥ 16), difference divisible by m; d < 0: both sides 0; 20 − (1·2 + 0·2) = 18 | holds, error 0 | none |
| 5.1 | (2, 1, 0); (1, 1, 0) | ρ 24, q 16, β 1536, γ 3072, F 2000, C 28004, λ 688275456, η 4228764401664; q 8, β 384, γ 768, λ 172068864 | Check true | none |
| 5.3, 5.4 | c(τ) = −3, j = −4, N = 0; the witness c(τ) = −3, m = 2, e = −1, w = 1, N = 5, j = 1; w = 0, N = 1 | slope −1: 7 ≤ 0 false; slope +1 accepts at exponent −7; witness: −2 ≤ 0, 2 ≤ 5, 2 ≤ 10λ, 0 ≤ 5, −3 ≤ 0, exponent −3 = (1 − 3) + (−1); limit 1 at vol > S = 0 | sign pinned; (iii) needs w ≥ 1 | none |
| 6.2 | the window modulo m; `ExpansionClause` against `PatchRule` | `(−λ′ + M)W < 0 < η′W` for W ≥ 1, λ′, η′ > 2M; the body of `PatchRule` after `∀ᶠ w` is `ExpansionClause φ K M L H w` word for word | holds | none |
| 6.3, 6.4 | the cooled mass bound, 1,029 cases (a, K ≤ 3); five cold records, one port, a = 1 | 0 failures of `4a·mass(α) ≤ mass(d) + 4aK·terms(d)`; 20 > 17 | holds; cooling alone insufficient | none |
| 7.1, 7.2, 7.4 | the exponent of 7.2 for h < 1000; the charge bound | `6 + 2000(h+1) ≤ 4096(h+1)` always; exp coordinate ≤ `KZ + (η+M)·2w ≤ (K+1)Z`; buffer(1) at (2, 1, 0) is 8457528806416 | holds | none |
| 8.1 | the error budget | `2F + 4 ≤ C` (4004 ≤ 28004 at (2, 1, 0)); `8γ(C+2) ≤ λ` by definition | holds | none |
| 8.2 | 30,000 random instances meeting the hypotheses (a, K ≤ 2, M ≤ 3, w ≤ 2, exponents at the edges of both windows) | 0 failures of `a·Σm′ ≤ N` and of `d + Σe ≥ −depth(w, N)` | holds | none |
| 9.3, 9.4 | the count; I empty | `2wN + 2N ≤ 8wN` for w ≥ 1; the two bundle values differ only for j < −λ·2w·N, by `2^j ≤ 2^(−2N)`, and by 0 modulo m | holds | none |
| 10.1, 10.2 | T ∈ {3, 8}, p, z ∈ {0, 2}, t ∈ {0, 3}, K = 2; (11) at K = 1, t = 0 | `4096^T·B(t+1) = B(t+13)`; `2λ·2·width(T)·a^T·B(z)·B(1) = 4λ·B(p+z+t+15)`; quota(r) = a·quota(r+1); T = 8: 412.68 > 256; T = 9: 464.26 ≤ 512 | holds | none |
| 11.1–11.5 | the stage arithmetic | #Δ = 1 = dim(0); #Δ + 4 ≤ dim(r+1); quota(r) = a·quota(r+1) gives N ≤ a·N′; err(2·quota(r)) with quota(r+1) < quota(r) gives err(quota(r+1)); err(quota(T)) is the error of a compression exactly | holds | none |
| 12.1 and `plan_eventually` | the eleven conditions as T grows; the degrees; the threshold | every condition compares a quantity of exponent polynomial in T with `2^T` or more; degrees 5, 5, 23, 23, 47, 101; log₂ K = 7865435.0416 at a = 2, 2,367,732 decimal digits | holds; Check true | none |
| 13.1, 13.2 and their Lean forms | t = 0; p = 0; the empty family; 13.1 from 13.2 | B(0) = 1: at most two states, kits within `2^(B(100))` records; in Lean, `compression_input` is `fun h p z t _ => compression_every_t …`, which elaborates | holds; t ≥ 100 unused | none |

**Duplication audit.** Mathlib declarations opened at the pin: `Fintype.prod_sum` (Mathlib/Algebra/BigOperators/Ring/Finset.lean), `Fintype.prod_sigma` (Mathlib/Data/Fintype/BigOperators.lean), `Finset.abs_sum_le_sum_abs` (Mathlib/Algebra/Order/BigOperators/Group/Finset.lean), `Nat.card` (Mathlib/SetTheory/Cardinal/Finite.lean), `Filter.atTop` (Mathlib/Order/Filter/AtTopBot/Defs.lean), `Filter.comap` (Mathlib/Order/Filter/Defs.lean), `Filter.eventually_atTop` (Mathlib/Order/Filter/AtTopBot/Basic.lean), `Filter.eventually_comap` (Mathlib/Order/Filter/Map.lean), `finsum` (Mathlib/Algebra/BigOperators/Finprod.lean). All exist. The pinned Tau Ceti has no port map, local rule, cost gate or bundle value. Searched by object on main and at the open heads: environment sockets, cut decks, reset decks, extended gates, well kits, the clipping predicate, and the Lean names `envSocket`, `CutDeck`, `overhead`, `Params`: no other roadmap states them ("clip(" on main is a different object in two roadmaps). Of the definitions the Lean file restates from the base roadmap, 23 are word for word those of that roadmap's own Lean file and two more (`PortMap.Connected`, `Scale.N`) differ only in a bound-variable name or an unfolded abbreviation; the panels of Part II's file are an equivalent phrasing. No open pull request changes this roadmap, drops an id it cites, or is a second copy.

Overlap check: read NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartII, PlanarPricesInPositiveCharacteristic, ArithmeticTensorPricesPartII; the statement (I2_φ) is owned by NoPatchRuleByDiagonalization §4.3, which assigns its route to this part; its class-free forms by PlanarPricesInPositiveCharacteristic §2.4 and ArithmeticTensorPricesPartII §8.1(c); windows and substitution by NoPatchRuleByDiagonalizationPartII §3.3; nothing else is shared.

**Supplier order.** The dependency check:

    depcheck: 81 roadmaps, 302 edges, 0 problem(s)

The check of the Needs lines, on the README as it stands:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalization (pull request 7807 at 665c444); PlanarPricesInPositiveCharacteristic (pull request 7654 at 031ad26); NoPatchRuleByDiagonalizationPartII (pull request 7944 at 43e69c7)
    sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD and no CYCLE line. Neither output mentions Part VII: that is R01.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, 3.2, 4.3, 4.4, 6.2, 6.3, 8.1, 9.4, 11.1, 11.3 | NoPatchRuleByDiagonalization §§1.1, 1.2 | open head 665c444 | yes: ω_φ, μ_φ, expansion; nearness with (b)(i)–(iv) | |
| 10.1, 10.2, 12.1 | NoPatchRuleByDiagonalization §1.3 | same | yes: f, T, B(i), L = B(10⁶), N, D | |
| 2.2, 3.1, 11.5 | NoPatchRuleByDiagonalization §§2.1, 2.3 | same | yes: flows, disks, open lifts, panels with b terminals; cuts for any names | |
| 1.2, 2.1, 3.1, 6.2, 6.3, 7.5, 13.1, 13.2 | NoPatchRuleByDiagonalization §3.2 | same | yes: local rules, smallness, partition functions, pieces, PR_φ | |
| 0.1, 1.1, 1.5, 2.1, 2.2, 3.1 | NoPatchRuleByDiagonalization §3.3 | same | yes: sockets, realisation, (a)(ii), kits with heat, decks, full kits | |
| 1.1, 1.4, 1.5, 3.1, 3.2, 5.2–5.4, 8.1, 9.1, 9.2, 9.4, 11.1, 11.4, 13.1, 13.2 | NoPatchRuleByDiagonalization §3.4 | same | yes: configurations, gates, κ_φ, bundle values, slabs, compressions for every t, CP_φ | |
| 2.1, 2.3, 7.1, 7.4, 9.1–9.4, 11.3, 11.5, 13.1, 13.2 | NoPatchRuleByDiagonalization §§4.1, 4.3 | same | yes: the classes; (I2_φ), route assigned to Part VIII | |
| Conventions, 0.1, 2.1, 2.2 | PlanarPricesInPositiveCharacteristic §2.2 | open head 031ad26 | yes: environments, tests, limited and sparse maps, (a), (b), (d), (e) with the constant | |
| 6.3 | NoPatchRuleByDiagonalizationPartII §3.3 | open head 43e69c7 | yes: windows, substitution, the glued map | |
| 13.1 (comparison) | NoPatchRuleByDiagonalizationPartII §§3.2(b), 4.3; PlanarPricesInPositiveCharacteristic §2.4 (c_m); ArithmeticTensorPricesPartII §8.1(c) | open heads | yes | prose only |
| 1.4, 1.5, 2.2, 3.1 | NoPatchRuleByDiagonalizationPartVII 1.1, 2.1, 2.2, 2.4 | board design only | yes: 2.2(b) keeps costs and masses; the unique-lift criterion | R01 |
| 1.5, 2.1, 2.2, 11.3, 11.4 | NoPatchRuleByDiagonalizationPartVII 3.1–3.3 | board design only | yes: 3.1(b); 3.2(c) with `16·#X` and `8·#{P}`; at most `8·#records` keys | R01 |
| 1.5, 7.4, 9.3, 9.4 | NoPatchRuleByDiagonalizationPartVII 4.1–4.3 | board design only | yes: 4.2(a) (a nonzero aggregate weight gives a configuration over c); 4.3 | R01 |
| 3.1 | NoPatchRuleByDiagonalizationPartVII 5.1, 5.2 | board design only | yes | R01 |
| 9.1 | NoPatchRuleByDiagonalizationPartVII 7.1 | board design only | yes | R01 |
| 1.5, 6.3 | NoPatchRuleByDiagonalizationPartVII 8.1, 8.2 | board design only | yes: 8.1(d) for q ≥ 1; 8.2(iii) with `(m + 2)^(n + #I)` | R01 |
| 1.2, 2.1, 2.2, 6.1, 6.3, 7.2, 7.3, 7.5 | NoPatchRuleByDiagonalizationPartVII 9.1–9.3 | board design only | yes: the guarantee; `(#records + 1)^K` descriptors; k_d ≥ 1 without terminals | R01 |
| 6.3, 7.1, 7.5, 9.1, 9.2 | NoPatchRuleByDiagonalizationPartVII 11.1–11.4 | board design only | yes: 11.2(c), 11.3(a) | R01 |
| 6.1, 6.3, 6.4, 7.1, 7.2, 7.4, 7.5, 9.1, 9.2, 9.4 | NoPatchRuleByDiagonalizationPartVII 12.1–12.3, 13.1, 13.2 | board design only | yes | R01 |
| 12.1 (Check), 13.1 (comparison) | NoPatchRuleByDiagonalizationPartIII §§2.4, 3.4, 7.4 | board design only | yes: the three sections exist with these subjects | prose only; C01 |

**Completeness.** Every section has its hypotheses, a Locator line, a Needs line and a route or the words "a definition". The Checks I evaluated are true and each can fail (the rows above). The layers carry the numbering the filed text fixes and that the later parts cite; the Needs lines force 5 after 4, 6 after 5, 7 after 6, 9 after 7 and 8, 11 after 10 and after 2, 7 and 9, and 13 after 11 and 12. No layer is named after a file of the library.

**The Lean form.** `lake env lean` on `Suggested.lean` from the content checkout at the pins: seven warnings `declaration uses 'sorry'` (lines 640, 679, 700, 714, 836, 846, 854) and no other message. No `set_option`, no `sorry` in a definition, `theorem` throughout, one module docstring, a docstring on every declaration. The elaborated types of the seven theorems keep every binder their README statements name (`[Fintype V]`; `[Fintype Δ]`, the assembly condition and 1 ≤ b in `reset`; every bound in the two clipping theorems; `a = 2^(p+1)` and the eventual clause in `plan_eventually`). All 92 declared names appear in the README, and every backticked name in the README that is not a Mathlib name is declared.

**Headline theorems and padding.** From the Summary: the compression input (13.1, with 13.2), one round (9.3, 9.4), clipping (4.4, with 4.3), the reset (2.3). The first, third and fourth are stated; one round is named in the module docstring as not statable, and the reason holds: correctness of a catalog needs descriptors, alternatives and the expanded deck, which no supplier's Lean file declares. The one-tactic probe (`rfl`, `simp`, `infer_instance`, and `simp` with the definitions unfolded) on a copy of the file closes none of the seven theorems. `compression_input` follows from `compression_every_t` in one term; that is the filed headline beside its general form, as it should be, and not padding.

Downstream use: 13.1, the input (I2_φ) that NoPatchRuleByDiagonalization §4.3 assigns to this part, 8 clauses: the four classes → NoPatchRuleByDiagonalization §4.1 (in Lean, the four class definitions); a reading → its §1.1; PR_φ → its §3.2, the clause named in 6.2; for all p, z and t ≥ 100 some T₀ → 12.1; a scale with T ≥ T₀ → its §1.3; a family of slabs with a terminal each, within size B(p) and width B(t) → its §3.4; a compression with parameters z and t → 11.5 through 11.1–11.4; CP_φ → its §3.4. Stated in Lean as `compression_input`; it elaborates with no hypothesis beyond the README's.
Downstream use: 12.1, the threshold the planned Part X is to cite (its filed text names §12 of this part), 5 clauses: parameters with a = 2^(p+1) → 5.1; E for all large W → 6.2 and Mathlib `Filter.atTop`; z, t, σ → 10.1; some T₀ → the degree count; the plan at every scale with T ≥ T₀ → 10.1. Stated as `plan_eventually`.
Downstream use: 0.1, the step the planned Part IX is to use (its filed text names §2(b)(i) of this part), 4 clauses: an alphabet and environments → PlanarPricesInPositiveCharacteristic §2.2; the socket of an environment → 0.1; realisation → NoPatchRuleByDiagonalization §3.3; the environments of the labelling by the centres → 0.1. Stated as `realises_envSocket_iff`.

Source independence: 12 passages compared with 1 source (the docstrings and headers of Well, Ready, overhead, the header of GrammarReset.lean, Clip and the header of Clip.lean, the Params constants, allowance, Correct, the compression property, Plan and Stage, against 1.1, 1.2, 1.3, the opening of Layer 2, 4.1, the title of Layer 4, 5.1, 6.1, 6.4, 13.2, 10.1 and 11.1, and the docstrings of `Kit.Well` and `overhead` in the Lean file); the longest shared run is four words, in the title of Layer 4; largest share OAI26lib, 44 of 44 locators; contents compared with the section headings of its four main files (fifteen headed runs against fourteen layers): independent (Layer 1 joins the two ends of GrammarReset.lean, Layer 0 comes from another file, Layers 5, 6 and 7 each join two headed runs, and the numbering is the filed text's).

Research link: 13.1 is the step from the patch rule to compression in the diagonal argument of the OpenAI Math Release formal library (OpenAI, 2026), whose final statement no_patch applies it; the failure of the patch rule feeds that collection's statements on divisor classes on surfaces over finite fields and on Ш over function fields. Rests on the README's Summary and OAI26lib (NoPatch.lean, read).

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and fit for OAI26lib (openai/math at 25d68c0, unrefereed Lean; 13.1 is its PatchImpliesCompression.stepFlavor, read). Field: mathematics (combinatorics of maps and exact counting). No cited author is the pull request's author.

Filed text: 21 sections compared (scope, statuses, notions of Parts I–III, statements from Part VII, conventions, §§1–13, not in this part, why it matters, known sources), board issue 40846; departures: none. The filed citations of Part VII are carried, and are the ones the check of the Needs lines refuses when written with the sign (R01). The filed sections of Parts I, II, III and VII are followed to the ids those texts have now; the slip "PlanarPricesInPositiveCharacteristic §1(b)(c_m)" is corrected to §2.4 (c_m), which I read. The end goal of the filed "Why it matters" opens the Summary.

## Not verifiable

- The Part VII and Part III sections were read in designs that are not accepted; their numbering and wording can still change before those roadmaps exist, and the rows above hold for the text I read only.
- The counts of the random-instance Checks (2,072, 2,940, 2,000, 20,000, 5,184 and the like) are the author's runs; my own runs over the same ranges, with other counts, found no failure.

Automatic checks set aside as false positives: the two leads that no roadmap is named NoPatchRuleByDiagonalizationPartVII or NoPatchRuleByDiagonalizationPartIII are not set aside: both are true of main, of the open pull requests and of the merge order, and are R01 and C01. The ten leads that a Lean name of the README occurs nowhere in the pinned libraries are set aside: each is declared in this package's `Suggested.lean`.

## Source issues

- none

## For the human reviewers

- Supplier order: 116 citations of NoPatchRuleByDiagonalizationPartVII (packages/NoPatchRuleByDiagonalizationPartVIII/README.md, from line 95) rest on a board design not yet accepted; the merge order has this roadmap right after Part II. Part VII must be accepted and placed before it.
- Licence: `Suggested.lean` restates definitions of openai/math, lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal (Clip.lean, GrammarReset.lean, GrammarExpand.lean, GrammarSpec.lean, PatchSpec.lean), several with the same names (`Clip`, `overhead`, `Params`, `PatchRule`, `reset`). The manifest records Apache-2.0.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "2aeddcb44028fa824a4c119e911b2bb08ae55089", "job": "REV-PKG-NoPatchRuleByDiagonalizationPartVIII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
