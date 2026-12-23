# Review of NoPatchRuleByDiagonalizationPartVIII (pull request #8049 at 843b75d)
**Verdict:** accepted

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit for OAI26lib (github.com/openai/math at 25d68c0, unrefereed Lean, read: 13.1 is PatchImpliesCompression.stepFlavor). Field: mathematics (combinatorics of port maps, exact counting). The library's author is OpenAI, not the pull request's author.

**Summary.** Accepted: nothing in the roadmap is false, unsupported or unowned; the fifteen sampled sections agree with the formal library they cite, the restated Lean definitions match the base roadmap and the library's specification, every recomputed constant and Check holds, and `Suggested.lean` elaborates with `sorry` as its only warning, none of its six theorems closing in one tactic. There is one small correction, to the pull request's description, and no format note. Two matters are left for the human reviewers: the supplier NoPatchRuleByDiagonalizationPartVII is still only a board design, and the arrangement and licence of the one source need a decision.

## C01 — The description says that every roadmap the README names off main is a consumer, but NoPatchRuleByDiagonalizationPartVII is a supplier with no pull request

A reader of the description would conclude that this pull request can merge once the six pull requests of its merge-order paragraph have merged. In fact the README cites NoPatchRuleByDiagonalizationPartVII for about thirty sections of the calculus of records (for example on the needs lines of 1.5, 2.2, 6.3, 7.1 and 9.1). That roadmap is an accepted board design. It is not on main and has no pull request, so the merge-order paragraph cannot list it. The sentence that is wrong is: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite."

It would be right to add: "NoPatchRuleByDiagonalizationPartVII, which the README cites throughout for the calculus of records, is an accepted design on the board with no pull request yet. This pull request merges after it." The README already says "the planned" at each mention, so it needs no change.

## Verified sound

| statement | instances tried | values computed (README side / library or recomputation) | result |
| --- | --- | --- | --- |
| 0.1 environment sockets | one vertex, ports 0–1 paired, 2–3 stubs; keys without ports | env (λ,1),(λ,0),(λ,2),(λ,3), 4 distinct sockets; Map.match_env is the same iff; port-free keys: pairing map realises (λ,λ)⁴, env records (λ,1)≠(λ,0) | holds; Checks true |
| 1.2 ready | K = 0, K = 1 | K=0: (#rec+2)^0 = 1 ≤ 2^w is vacuous; K=1: #rec ≤ 2^w − 2; library Ready has the same seven fields | holds |
| 1.3 overhead | (1,0,0,0,0) | ℓ = 2^1002, overhead = 2^5018 + 2, least w with overhead ≤ 2^w is 5019 (exact) | holds |
| 1.5(iv) | one-record deck, message (0,1) at stub port 2 | weight 0, full kit has no configuration, budget at N = 0 holds vacuously, volume_1 = 1 > 0 | the hypothesis is needed; Check true |
| 2.1 message bounds | K=1,w=1; K=0,w=4; heat 0 | 16·4 = 2^6 > 2^4; 2^8 = 2^8; 2^(w+3) ≤ 2^(2w) iff w ≥ 3 | holds; w ≥ 4 needed |
| 2.3 reset | library `reset` | same hypotheses: finite Δ, (PC), well, 4 ≤ w, b ≤ A, scheme ≤ (A+2)^σ, overhead ≤ 2^w; labels ≤ (b+1)·2(K+1)(2Z+1)^#Δ(A+b+2)^1000(A+2)^σ ≤ ℓ when b ≤ A | holds |
| 3.2 initial gate | j = 1; I = ∅ | Γ₀ rejects (1,0) as 0+1 > 0, so BV = 0, against 2·ΠS dyadic; I = ∅ gives ω(j) on both sides; Init.bundle and Init.budgeted have the same hypotheses | holds |
| 4.2 clipping lemma | 33,787 random Clip instances (B≤3, L≤6, w≤3, N≤5); e₁ = −5 | 0 failures; −5 < −2 = −2LwN without e_i ≥ −Lw | holds; Check true |
| 4.3 dyadic clipping | 2,953 random instances in exact rationals; L = 2 versus 64 | 0 failures; with L = 2, 3/2 lies 1/2 > 1/4 from 2ℤ; with L = 64 the tuple is kept exactly | holds |
| 4.4 every reading | 2,000 random instances mod 2, 3, 5; 4·5 mod 3 | 0 failures, error 0; 20 − 2 = 18 ≡ 0 (mod 3); expands_prod has the same hypotheses | holds |
| 5.1 parameters | (2,1,0); (1,1,0) | ρ=24, q=16, β=1536, γ=3072, F=2000, C=28004, λ=688275456, η=4228764401664; q=8, β=384, γ=768 | Checks true |
| 5.2 sound gates | Γ₀; GateOK | the four clauses are the library's; Γ₀: \|1\| ≤ 1, \|0\| ≤ S, g(τ)=1, l(τ)=0 | holds |
| 5.4 tariff lemma | 20,000 random gates and tariffs (λ≤4, γ≤3, w≤2, N≤6); witness; w = 0 | 0 failures of (i),(ii); tariff (−3;2,3,0,−4) accepted, ex = −3 = (1−3)+(−1); at w=0, N=1 the limit 1 exceeds S=0 | holds |
| 6.2 expansion clause | CanExpand; mod m | c ≤ 2^(2W), four bounds, Expands: identical; mod m (−λ′+M)W < 0 < η′W for W ≥ 1 | holds |
| 6.3 alternatives | cooled bound, all heat sequences, a,K ≤ 3; cold part | 1,029 cases (recounted), 0 failures; 5 cold records, 1 port: 20 > 17 = allowance | holds; Checks true |
| 6.4 correct catalogs | library Correct, catalog | 5 fields identical; catalog from Ready and CanPatch(w) = E(K,M,λ,η,2w) | holds |
| 7.2 | h = 0…999 | 6 + 2000(h+1) ≤ 4096(h+1) for all | holds |
| 8.1 joint value | joint_value; (2,1,0) | same hypotheses; 2F+4 = 4004 ≤ C = 28004 | holds |
| 9.1 fibre | Step.fiber | (SR), GateOK, acceptance, volume ≤ N, exhibits give err(4·2w·N) | holds |
| 9.3 budget | Step.budgeted; a = 1 | no GateOK; w ≥ 1, 4aK·Σb ≤ N ≤ aN′, depth ≤ S; at a = 1 no drop | holds |
| 9.4 bundle values | Step.near; I = ∅ | Σb ≤ N, GateOK, budget give err(2N); with I = ∅ the coefficients differ iff j < −λ2wN, where 2^j < 2^(−2N) | holds; Check true |
| 10.1 plan | 3 and 10 sufficient; (11) | 604 and 333 cases (recounted), implications hold; T=8: 412.7 > 256, T=9: 464.3 ≤ 512 | holds |
| 10.2 schedule | Plan lemmas | quota_drop, quota_start, terminals_le_quota, basic_width, buffer_le_cap, labels_ok, depth_ok are the README's clauses | holds |
| 11.4 final stage | Plan.finish | trims, tiny_trim with (10),(11), size_le_volume with q ≥ 8 | holds |
| 12.1 large scales | Params.plan; separator constant | the hypotheses are plan_eventually's; log₂K = 7865435.0416, 2,367,732 digits; η ≥ 16γ²(C+2) at 3 triples | holds |
| 13.1 compression input | stepFlavor | (CS) at 12·2^(p+1), PR at K, params (2^(p+1),K,M), plan, compress; t ≥ 100 discarded | holds |
| 13.2 every t | t = 0 | small at B(0) = 1: ≤ 2 states, messages in {0,1}²; kits ≤ 2^B(100) records | holds |
| Lean carriers | HasCompression, CompressionProperty, Kit, Refines, CutDeck | match Grammar.Compression + Tiny, HasCompression (GrammarSpec), Part VII §§2.1, 3.1, 9.1 and base §§2.1–3.4 clause for clause | faithful |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1, 1.1, 1.5, 2.1, 2.2, 3.1 | NoPatchRuleByDiagonalization §3.3 | yes (#7807 at 665c444) | yes | sockets, realisation, (a)(ii), kits with heat, decks, full kits |
| 1.1, 1.4, 1.5, 3.1, 3.2, 5.2, 5.3, 5.4, 8.1, 9.1, 9.2, 9.4, 11.1, 11.4, 13.1, 13.2 | NoPatchRuleByDiagonalization §3.4 | yes | yes | configurations, gates, κ_φ, bundle values, slabs, compressions, CP_φ |
| 1.2, 2.1, 3.1, 6.1–6.3, 7.5, 13.1, 13.2 | NoPatchRuleByDiagonalization §3.2 | yes | yes | local rules, smallness, partition functions, pieces, PR_φ |
| 2.1, 2.3, 7.1, 7.4, 9.1, 9.2, 9.3, 9.4, 11.3, 11.5, 13.1, 13.2 | NoPatchRuleByDiagonalization §4.1 | yes | yes | (PC), (OL), (SR), (CS) |
| 2.2, 3.1, 11.5 | NoPatchRuleByDiagonalization §2.1 | yes | yes | panels with b terminals |
| 2.2 | NoPatchRuleByDiagonalization §2.3 | yes | yes | cuts for names |
| 3.2, 4.4, 6.2, 6.3 | NoPatchRuleByDiagonalization §1.1 | yes | yes | readings, expansions |
| 4.3, 4.4, 8.1, 9.4, 11.1, 11.3 | NoPatchRuleByDiagonalization §1.2 | yes | yes | nearness, (b)(i)–(iii) |
| 10.1, 10.2, 12.1 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales, T^f < 2^T |
| 13.1 | NoPatchRuleByDiagonalization §4.3 | yes | yes | (I2_φ) |
| 0.1, 2.1, 2.2, 12.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes (#7654 at 031ad26) | yes | environments, (d), (e), K = 1025^(32768a)(8a+1) |
| 6.3 | NoPatchRuleByDiagonalizationPartII §3.3 | yes (#7944 at 43e69c7) | yes | windows, substitution (a) |
| 1.4, 2.2, 3.1 | NoPatchRuleByDiagonalizationPartVII §1.1 | yes (board design) | yes | unweighted kits, masses |
| 1.5, 2.2 | NoPatchRuleByDiagonalizationPartVII §2.1 | yes | yes | projections |
| 1.5 | NoPatchRuleByDiagonalizationPartVII §2.2 | yes | yes | (b) masses and costs kept |
| 2.2 | NoPatchRuleByDiagonalizationPartVII §2.4 | yes | yes | unique-lift criterion |
| 2.2, 11.3, 11.4 | NoPatchRuleByDiagonalizationPartVII §3.1 | yes | yes | refinements, (b) bundle values |
| 2.1, 2.2 | NoPatchRuleByDiagonalizationPartVII §3.2 | yes | yes | (a) matching patterns, (c) 16·#X and 8·#P |
| 1.5, 11.4 | NoPatchRuleByDiagonalizationPartVII §3.3 | yes | yes | trimming, ≤ 8·#records keys |
| 1.5, 7.4, 9.3 | NoPatchRuleByDiagonalizationPartVII §4.1 | yes | yes | (a) projection of the full kit |
| 1.5 | NoPatchRuleByDiagonalizationPartVII §4.2 | yes | yes | (a) nonzero aggregate weight lifts |
| 9.4 | NoPatchRuleByDiagonalizationPartVII §4.3 | yes | yes | (b) regrouped bundle value |
| 3.1 | NoPatchRuleByDiagonalizationPartVII §5.1 | yes | yes | transfer |
| 3.1 | NoPatchRuleByDiagonalizationPartVII §5.2 | yes | yes | socket count |
| 9.1 | NoPatchRuleByDiagonalizationPartVII §7.1 | yes | yes | boundaries, 2^(2lΣk) |
| 1.5, 6.3 | NoPatchRuleByDiagonalizationPartVII §8.1 | yes | yes | (c) additivity, (d) #m ≤ μ_q |
| 1.5 | NoPatchRuleByDiagonalizationPartVII §8.2 | yes | yes | (iii) (m+2)^(n+#I) |
| 1.2, 2.1, 2.2 | NoPatchRuleByDiagonalizationPartVII §9.1 | yes | yes | cut decks, guarantee |
| 6.1, 6.3 | NoPatchRuleByDiagonalizationPartVII §9.2 | yes | yes | descriptors, open lift along ports |
| 6.3, 7.2, 7.3, 7.5 | NoPatchRuleByDiagonalizationPartVII §9.3 | yes | yes | size ≤ K, k ≤ 4·size, (#rec+1)^K |
| 7.1, 9.2 | NoPatchRuleByDiagonalizationPartVII §11.1 | yes | yes | (a) exhibits given (OL) |
| 7.1, 9.1, 9.2 | NoPatchRuleByDiagonalizationPartVII §11.2 | yes | yes | (c) sums over parts |
| 9.1, 9.2 | NoPatchRuleByDiagonalizationPartVII §11.3 | yes | yes | (a) a·Σk ≤ #c given (SR) |
| 6.3, 7.5, 9.1 | NoPatchRuleByDiagonalizationPartVII §11.4 | yes | yes | factorised weight |
| 6.1, 6.3, 6.4, 7.5 | NoPatchRuleByDiagonalizationPartVII §12.1 | yes | yes | alternatives, catalogs |
| 7.2, 7.4 | NoPatchRuleByDiagonalizationPartVII §12.2 | yes | yes | expanded deck, charges |
| 7.1 | NoPatchRuleByDiagonalizationPartVII §12.3 | yes | yes | expanded deck is a deck |
| 7.1, 9.1, 9.2, 9.4 | NoPatchRuleByDiagonalizationPartVII §13.1 | yes | yes | bijection of choices |
| 7.1, 9.1, 9.2 | NoPatchRuleByDiagonalizationPartVII §13.2 | yes | yes | accounting |

- Downstream use: 13.1 (I2_φ), consumed by NoPatchRuleByDiagonalization §4.3 and §5.1(b), 6 clauses: reading → base §1.1, `Reading`; four classes → base §4.1 and PlanarPrices §2.2(a),(b),(d),(e), `PanelCertClass` and the others; PR_φ → base §3.2, `PatchRule`; CP_φ → base §3.4, `CompressionProperty`, `HasCompression`; scales → base §1.3, `Scale`; route → 5.1, 6.2, 11.5, 12.1. `compression_input` elaborates.
- Downstream use: 12.1, the threshold the planned Part X consumes, 5 clauses: parameters → 5.1, `Params`; E → 6.2, `ExpansionClause`; the plan → 10.1, `Params.Plan`, with overhead 1.3, buffer 7.3 and depth 5.1; "all large" → Mathlib `Filter.atTop`; the scale → base §1.3. `plan_eventually` elaborates.
- Downstream use: 2.2(i)/0.1, which the planned Part IX consumes, 3 clauses: environments → PlanarPrices §2.2; realisation → base §3.3; sockets of environments → 0.1. These are README-only, by design.
- Source locators checked: 15 sampled sections, plus 4.3, 12.1, 13.1 and 13.2, against OAI26lib at 25d68c0 (GrammarSocket, GrammarReset, Clip, GrammarExpand, GrammarStep, PatchSpec and GrammarSpec); all agree. No locator is flagged unverified.
- Library declarations opened at the pin, all present: `Fintype.prod_sum` (Algebra/BigOperators/Ring/Finset.lean), `Filter.atTop`, `Filter.comap`, `Filter.eventually_atTop`, `Filter.eventually_comap`, `Finset.abs_sum_le_sum_abs`, `Fintype.prod_sigma`, `Nat.card`, `finsum`. Tau Ceti has no port maps, kits, local rules or patch rule, as the contracts say.
- Cross-roadmap citations: 124 needs citations of 39 distinct sections in 5 roadmaps, all resolved: base #7807, PlanarPrices #7654, Part II #7944, ArithmeticTensorPricesPartII #6991 §8.1(c) (comparison), and Part VII's accepted board design.
- Automatic checks: all passed at 843b75d. The dependency check reports "depcheck: 84 roadmaps, 341 edges, 0 problem(s)". The section check reports "0 finding(s) against afdb92ce547f".
- Section check, rerun on a throwaway copy of the tree with Part VII's design added: 0 CYCLE and 0 UNRESOLVED. Every bare "NoPatchRuleByDiagonalizationPartVII x.y" is read as Part VII §x.y and none as this roadmap's own.
- Elaboration: `lake env lean` gives six warnings, all `declaration uses sorry`. In the one-tactic probe (rfl, trivial, omega, decide, infer_instance, simp, aesop), none of the six theorems closes. Every binder is explicit in the signatures.
- Filed text: 13 sections compared; departures: none. Beyond the filed text are Layer 0 (the planned supplier statement, stated here as allowed while NoPatchRuleByDiagonalization is a pull request), 13.2 and the Lean file.
- Numerical Checks recomputed in exact arithmetic: 5.1, 1.3, 7.2, 10.1 (case counts 604, 333), 6.3 (1,029 cases) and 12.1 (log₂K); random tests of 4.2, 4.3, 4.4 and 5.4 found 0 failures.

Overlap check: read NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartII, NoPatchRuleByDiagonalizationPartVI, PlanarPricesInPositiveCharacteristic and NoPatchRuleByDiagonalizationPartIV. The shared objects are:
- readings, kits, gates and compressions: owned by NoPatchRuleByDiagonalization, cited;
- windows: owned by Part II, cited;
- environments and the classes: owned by PlanarPricesInPositiveCharacteristic, cited.

Part VI's "clipping" (5.3) is another lemma, D/PatchFinish's clip, so it is not shared. Part IV shares nothing.

Source independence: 14 passages compared with 1 source (OAI26lib):
- the docstrings of Env.sock, Well, Ready, Params, GateOK, Clip, Correct, joint_value and Plan;
- the headers of GrammarReset, Clip, GrammarExpand and GrammarStep, against the openings of Layers 2, 4, 5, 6 and 9.

The longest shared run is four words ("round on a bundle"). Largest share: OAI26lib, 44 of 44 locators. Contents compared with the section headings of OAI26lib's four main files: independent. Layer 1 joins the head and the tail of GrammarReset, and Layers 5–7 regroup six sections of GrammarExpand into three. Layers 9–12 follow GrammarStep's four sections. The needs lines of 11.3 (9.3, 9.4, 10.1, 10.2), 12.1 (10.1) and 13.1 (11.5, 12.1) force that order, up to the transpositions 9/10 and 11/12 of independent layers.

Research link: 13.1 is the step from the patch rule to compression, input (I2_φ), of the diagonal argument in the OpenAI formal library (OpenAI, 2026). That library's final statement no_patch feeds its statements on divisor classes of surfaces over finite fields and on Ш over function fields. This rests on the README Summary and OAI26lib (GrammarStep.lean and GrammarSpec.lean, read).

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit for OAI26lib (github.com/openai/math at 25d68c0, unrefereed Lean, read: 13.1 is PatchImpliesCompression.stepFlavor). Field: mathematics (combinatorics of port maps, exact counting). The library's author is OpenAI, not the pull request's author.

## Not verifiable

- The ids §§2.4, 3.4 and 7.4 of the planned NoPatchRuleByDiagonalizationPartIII, named only in the comparison of 13.1 and the Check of 12.1. Its design text is not in this checkout. The board's review of that design lists 2.4 as (NS), 3.4 as (PC) and 7.4 as (CS), with the constant.

## Source issues

- none

## For the human reviewers

- NoPatchRuleByDiagonalizationPartVII, cited 116 times, is an accepted board design without a pull request, so this one must merge after it; its citations lack §, which keeps the section check silent until Part VII lands (README line 95).
- OAI26lib, the only source, is Apache-2.0, machine-written and unrefereed; Layers 9–12 follow GrammarStep.lean's four sections in order, and Layers 4 and 9 nearly repeat the titles of Clip.lean and GrammarStep.lean, as the filed text does.
