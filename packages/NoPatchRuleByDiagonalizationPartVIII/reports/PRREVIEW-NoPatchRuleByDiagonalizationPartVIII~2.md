# Review of NoPatchRuleByDiagonalizationPartVIII (pull request #8049 at 843b75d)
**Verdict:** accepted

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit for OAI26lib (github.com/openai/math at 25d68c0, an unrefereed Lean library, read: 13.1 is PatchImpliesCompression.stepFlavor of GrammarStep.lean). Field: mathematics (combinatorics of port maps and exact counting). The library's author is OpenAI, not the pull request's author.

**Summary.** Accepted: the head is the one the previous review read, and a second full reading finds no statement that is false, unsupported or unowned. The sampled sections agree with the formal library declaration by declaration, the recomputed constants and Checks hold, and `Suggested.lean` elaborates with `sorry` as its only warning. There is one small correction, to the pull request's description, which the previous review already asked for and which still stands; there is no format note. Two matters are left to the human reviewers: the supplier NoPatchRuleByDiagonalizationPartVII has no pull request yet and no tool sees the dependency, and the arrangement and licence of the single source.

## C01 — The description still says that every roadmap the README names off main is a consumer, while NoPatchRuleByDiagonalizationPartVII is a supplier with no pull request

This is the small correction of the previous review; the description is unchanged. A reader concludes from it that the pull request can merge once the six pull requests of its merge-order paragraph have merged. The README cites NoPatchRuleByDiagonalizationPartVII as a supplier on 27 needs lines (for example those of 1.5, 2.2, 6.3, 7.1 and 9.1) and lists it under "Exact supplier contracts"; that roadmap is an accepted design on the board, not on main and not a pull request. The sentence that is wrong is "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite."

The text that would be right adds: "NoPatchRuleByDiagonalizationPartVII, which the README cites throughout for the calculus of records, is an accepted design on the board with no pull request yet; this pull request merges after it." The README says "the planned" at each prose mention and needs no change for this.

## Verified sound

| statement | instances tried | values computed (README side / library or recomputation) | result |
| --- | --- | --- | --- |
| 0.1 environment sockets | socket at (v,i) against its partner; keys without ports | realised iff E_v records (c_v′, i′) at i for all darts: Map.match_env is this iff; port-free keys give (λ,λ) four times, pairing 0–1 realises | holds; Checks true |
| 1.1 well kits | heats 0,1,1,1 at w = 1 | 1 ≤ 2, 4 ≤ 4; library Well has the same four fields | holds |
| 1.3 overhead | (K,σ,A,Z,d) = (1,0,0,0,0); K = 0 | ℓ = 4·2^1000 = 2^1002, overhead 2^5018 + 2, w ≥ 5019; K = 0 gives 1 (proved by simp on the Lean definition) | holds |
| 1.5(iv),(v) | one-record deck with message (0,1) at a stub; N = 0 | socket ((2,0),(2,1)) not self-reverse, weight 0, volume_1 = 1 > 0; (2^w)^(N+#I) ≤ 2^(2wN) | holds |
| 2.3 reset (headline) | library `reset`; message bounds at K=1,w=1 and K=0,w=4 | same hypotheses (finite Δ, (PC), well, 4 ≤ w, b ≤ A, scheme ≤ (A+2)^σ, overhead ≤ 2^w); 2^6 > 2^4, 2^8 = 2^8 | holds |
| 3.1 kit of a slab | Init.kit, Init.well, Init.value; one-vertex slab | records ≤ A·2^u ≤ 2^w ≤ 2^((h+1)w) for w ≥ 0; S(0) = 1, S(1) = −1 | holds |
| 4.1 Clip | empty I; Lean at d=0, e=(1) | −LwN ≤ d ≤ 0; ¬Clip 1 1 1 1 0 (1) proved by simp | matches Clip.lean |
| 4.2 clipping lemma | 20,000 random Clip instances; e₁ = −5 | 0 failures of both conclusions; −5 < −2 = −2LwN | holds; Check true |
| 4.3 dyadic clipping | 2,949 random instances, exact rationals; L = 2 against 64; d = −25 | 0 failures; 3/2 at distance 1/2 > 1/4 from 2ℤ; 2^(−25) ≤ 1/2 | holds |
| 4.4 every reading (headline) | expands_prod; 4·5 modulo 3; I = ∅, N = 0, d < 0 | identical hypotheses; 20 − 2 = 18 ≡ 0; 2^d ≤ 1 = err(0) | holds |
| 5.1 parameters | (2,1,0), (1,1,0) | q=16, β=1536, γ=3072, F=2000, C=28004, λ=688275456 (also by `decide` on the Lean), η=4228764401664; q=8, β=384, γ=768 | Checks true |
| 5.4 tariff lemma | 20,000 random gates and tariffs; the witness; w = 0 | 0 failures of (i),(ii); acceptance −2≤0, 2≤5, 2≤10λ, 0≤5, −3≤0, ex = −3; limit 1 > S = 0 | holds |
| 6.3 alternatives | all heat families, a,K ≤ 3; cold part | 1,029 cases, 0 failures of 4a·mass(α) ≤ mass(d) + 4aK·terms; 20 > 17 | holds |
| 7.3 charges | tariff coordinate by coordinate | KZ; K·q^K ≤ Z; γ ≤ Z; KZ + (η+M)2w ≤ (K+1)Z: charge_bound gives (K+2)Z | holds |
| 7.5 factor bound | W = bits(w), n ≤ 12K | F·2w·12K ≤ C·2w as C − 12KF = 2F+4; 4w ≤ C·2w; abs_partition_le gives 2^(W·n) | holds |
| 8.2 joint shrink | joint_shrink | 2βΣlow ≤ N, 2βΣhigh ≤ N, 4aΣm′ ≤ 3N + N; lower bound −2λ·2wN = −depth | holds |
| 9.3 budget of outputs | Step.budgeted; a = 1 | hypotheses 0 < w, 4aKΣb ≤ N ≤ aN′, depth ≤ S, (OL), (SR), no soundness; a = 1 gives N ≤ N′ | holds |
| 9.4 bundle values | Step.near; I = ∅ | 2wN + 2N ≤ 8wN; coefficients differ only for j < −λ2wN, 2^j < 2^(−2N) | holds |
| 10.1 plan | sufficient conditions; (11) | 604 and 333 cases, 0 failures; T·log 3 + 50T ≤ 2^T fails exactly for T ≤ 8 | holds |
| 11.1 stages | Stage | #Δ ≤ dim r, GateOK at D, Well at (K, width, cap, area), near and Budgeted with P_0 true, P_r: e ≥ −D | identical |
| 11.2 initial stage | Plan.start | Unit, Init.gate, Init.well from (3), Init.bundle, Init.budgeted with quota_start | holds |
| 12.1 large scales (headline) | Params.plan; degrees; separator constant | same hypotheses; area, cap 5; factors 23, 23; ℓ 47; overhead 101; (6) 15; log₂K = 7865435.0416, 2,367,732 digits | holds |
| 13.1 compression input (headline) | stepFlavor | (CS) at 12·2^(p+1), PR at K, params (2^(p+1), K, M), plan with ML and LH, compress; t ≥ 100 and M > 0 discarded | holds |
| 13.2 every t (headline) | t = 0 | same term without the hypothesis; small at B(0) = 1 means ≤ 2 states, messages in {0,1}² | holds |
| one round (headline, 9.3 and 9.4) | docstring's reason | needs descriptors, alternatives and the expanded deck of Part VII Layers 9 and 12: a construction, not simple definitions | rightly not stated |
| Lean carriers | PatchRule, Piece, partitionFunction, HasCompression, CompressionProperty, Scale, Refines, CutDeck | PatchSpec and GrammarSpec clause for clause; 24 declarations textually equal to the base roadmap's file; Refines is Part VII §§2.1 and 3.1; guarantee is §9.1 | faithful |
| C01 | description against the README | 27 needs lines and a supplier-contract subsection cite Part VII; the description's sentence calls it a consumer | small correction |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1, 1.1, 1.5, 2.1, 2.2, 3.1 | NoPatchRuleByDiagonalization §3.3 | yes (open head 665c444) | yes | sockets, realisation, (a)(ii), kits with heat, decks, full kits |
| 1.1, 1.4, 1.5, 3.1, 3.2, 5.2, 5.3, 5.4, 8.1, 9.1, 9.2, 9.4, 11.1, 11.4, 13.1, 13.2 | NoPatchRuleByDiagonalization §3.4 | yes | yes | configurations, gates, κ_φ, bundle values, slabs, compressions for every t, CP_φ |
| 1.2, 2.1, 3.1, 6.1–6.3, 7.5, 13.1, 13.2 | NoPatchRuleByDiagonalization §3.2 | yes | yes | local rules, smallness, partition functions, pieces, PR_φ |
| 2.1, 2.3, 7.1, 7.4, 9.1, 9.2, 9.3, 9.4, 11.3, 11.5, 13.1, 13.2 | NoPatchRuleByDiagonalization §4.1 | yes | yes | (PC), (OL), (SR), (CS) |
| 2.2, 3.1, 11.5 | NoPatchRuleByDiagonalization §2.1 | yes | yes | panels with b terminals, one vertex per terminal |
| 2.2 | NoPatchRuleByDiagonalization §2.3 | yes | yes | cuts for names |
| 3.2, 4.4, 6.2, 6.3 | NoPatchRuleByDiagonalization §1.1 | yes | yes | readings, expansions, the two split proofs |
| 4.3, 4.4, 8.1, 9.4, 11.1, 11.3 | NoPatchRuleByDiagonalization §1.2 | yes | yes | nearness, (b)(i)–(iii) |
| 10.1, 10.2, 12.1 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales, T^f < 2^T, f ≥ 10^5000 |
| 13.1 | NoPatchRuleByDiagonalization §4.3 | yes | yes | (I2_φ), route assigned to this part |
| 0.1, 2.1, 2.2, 12.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes (open head 031ad26) | yes | environments, (d), (e), K = 1025^(32768a)(8a+1) |
| 6.3 | NoPatchRuleByDiagonalizationPartII §3.3 | yes (open head 43e69c7) | yes | windows, substitution without terminals |
| 1.4, 2.2, 3.1 | NoPatchRuleByDiagonalizationPartVII §1.1 | yes (accepted board design) | yes | unweighted kits, masses, realisations are panels |
| 1.5, 2.2 | NoPatchRuleByDiagonalizationPartVII §§2.1, 2.2, 2.4 | yes | yes | projections, (b) costs and masses kept, unique-lift criterion |
| 2.2, 11.3, 11.4 | NoPatchRuleByDiagonalizationPartVII §3.1 | yes | yes | refinements, (b) equal bundle values |
| 2.1, 2.2 | NoPatchRuleByDiagonalizationPartVII §3.2 | yes | yes | (a) matching patterns, (c) 16·#X and 8·#P |
| 1.5, 11.4 | NoPatchRuleByDiagonalizationPartVII §3.3 | yes | yes | trimmed kit, ≤ 8·#records keys, refines |
| 1.5, 7.4, 9.3, 9.4 | NoPatchRuleByDiagonalizationPartVII §§4.1–4.3 | yes | yes | (a) projection, 4.2(a) nonzero weight lifts, 4.3(b) regrouping |
| 3.1 | NoPatchRuleByDiagonalizationPartVII §§5.1, 5.2 | yes | yes | transfer, socket count |
| 9.1 | NoPatchRuleByDiagonalizationPartVII §7.1 | yes | yes | boundaries, 2^(2lΣk) |
| 1.5, 6.3 | NoPatchRuleByDiagonalizationPartVII §§8.1, 8.2 | yes | yes | (c), (d) #m ≤ μ_q; (iii) (m+2)^(n+#I) |
| 1.2, 2.1, 2.2, 6.1, 6.3, 7.2, 7.3, 7.5 | NoPatchRuleByDiagonalizationPartVII §§9.1–9.3 | yes | yes | cut decks, layouts with open lift, size ≤ K, k ≤ 4·size, (#rec+1)^K |
| 6.3, 7.1, 7.5, 9.1, 9.2 | NoPatchRuleByDiagonalizationPartVII §§11.1–11.4 | yes | yes | (a) exhibits given (OL), 11.2(c) sums, 11.3(a) ports given (SR), factorised weight |
| 6.1, 6.3, 6.4, 7.1, 7.2, 7.4, 7.5 | NoPatchRuleByDiagonalizationPartVII §§12.1–12.3 | yes | yes | alternatives, catalogs, expanded deck and its charges |
| 7.1, 9.1, 9.2, 9.4 | NoPatchRuleByDiagonalizationPartVII §§13.1, 13.2 | yes | yes | bijection of choices, accounting |

- Downstream use: 13.1, the input (I2_φ) that NoPatchRuleByDiagonalization §4.3 names and its §5.1(b) consumes, 6 clauses: reading → base §1.1, `Reading`; four classes → base §4.1 and PlanarPricesInPositiveCharacteristic §2.2, `PanelCertClass` and the others; PR_φ → base §3.2, `PatchRule`; CP_φ → base §3.4, `CompressionProperty`; scales → base §1.3, `Scale`; route → 5.1, 6.2, 11.5, 12.1. `compression_input` elaborates.
- Downstream use: 12.1, the threshold for the planned Part X, 4 clauses: parameters → 5.1, `Params`; E → 6.2, `ExpansionClause`; the plan → 10.1, `Params.Plan`; large scales → Mathlib `Filter.atTop`. `plan_eventually` elaborates.
- Source locators checked against OAI26lib at 25d68c0: the 15 sampled sections and 0.1, 4.2, 4.3, 5.2, 6.2, 6.4, 9.4, 11.4, 11.5, 13.2, in eight files; all agree. No locator is flagged unverified.
- Cross-roadmap citations resolved: 10 sections of the base, PlanarPricesInPositiveCharacteristic §§2.2 and 2.4, Part II §§3.2(b), 3.3, 4.3, ArithmeticTensorPricesPartII §8.1(c), and 27 sections of Part VII's accepted design.
- Automatic checks: all passed. Dependency check: "depcheck: 85 roadmaps, 341 edges, 0 problem(s)". Section check: "sections: 0 finding(s)". On a throwaway copy of the README with the Part VII citations signed, the section check reports 58 UNRESOLVED lines, "no roadmap has that name": the bare form is read as no citation while Part VII has no pull request.
- Elaboration: six warnings, all `declaration uses sorry`. One-tactic probe (rfl, trivial, omega, simp, infer_instance, simp_all): none of the six theorems closes. `#check @name` on the six: every hypothesis is an explicit binder.
- Previous review: no finding to recheck; its small correction C01 is not repaired (the description is unchanged) and is carried above.
- Filed text: 13 sections compared; departures: none. Its citation of PlanarPricesInPositiveCharacteristic §1(b)(c_m) follows that text to §2.4. The instance counts of the Checks of 4.2, 4.3 and 10.1 are recomputed ones. Beyond the filed text: Layer 0, 13.2 and the Lean file.

Overlap check: read NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartII, PlanarPricesInPositiveCharacteristic and the design of NoPatchRuleByDiagonalizationPartVII; readings, kits, gates, compressions and the named input (I2_φ) are owned by NoPatchRuleByDiagonalization, windows by Part II, environments and the classes by PlanarPricesInPositiveCharacteristic, the calculus of records by Part VII, all cited; environment sockets, the reset, clipping, the round and the schedule are stated nowhere else (searched by the library's declaration names over the open heads, main and the board's packages).

Source independence: 12 passages compared with 1 source (the docstrings of Clip, Well, Ready, overhead, Params, GateOK, joint_value, Env.sock and the headers of GrammarReset, Clip, GrammarExpand and GrammarStep against 4.1, 1.1, 1.2, 1.3, 5.1, 5.2, 8.1, 0.1 and the openings of Layers 2, 4, 6 and 9), longest shared run four words; largest share OAI26lib, 44 of 44 locators; contents compared with the section headings of its four main files: independent as a whole (Layer 1 joins the head and the tail of GrammarReset, Layers 5–7 regroup five sections of GrammarExpand), while Layers 9–13 follow GrammarStep's parts in order, an order the needs lines of 11.3, 12.1 and 13.1 force up to exchanging 9 with 10 and 11 with 12.

Research link: 13.1 is the step from the patch rule to compression in the diagonal argument of the OpenAI formal library (OpenAI, 2026), whose final statement feeds its results on divisor classes of surfaces over finite fields and on Ш over function fields; from the README Summary and GrammarStep.lean and GrammarSpec.lean of OAI26lib, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit for OAI26lib (github.com/openai/math at 25d68c0, an unrefereed Lean library, read: 13.1 is PatchImpliesCompression.stepFlavor of GrammarStep.lean). Field: mathematics (combinatorics of port maps and exact counting). The library's author is OpenAI, not the pull request's author.

## Not verifiable

- §§2.4, 3.4 and 7.4 of the planned NoPatchRuleByDiagonalizationPartIII, named only in the comparison of 13.1 and the Check of 12.1: the board holds its target and no design text.
- How the tools read the unsigned Part VII citations once Part VII is in the tree: not tested this round; at this head they read none of them.

## Source issues

- none

## For the human reviewers

- NoPatchRuleByDiagonalizationPartVII, a supplier on 27 needs lines, is an accepted board design with no pull request; its citations there carry no §, so no check and no merge-order paragraph records that this pull request must merge after it (README line 95).
- OAI26lib, the only source, is machine-written, unrefereed and Apache-2.0; Layers 9–13 follow the parts of GrammarStep.lean in order, and the titles of Layers 4 and 9 nearly repeat those of Clip.lean and GrammarStep.lean.
- `Suggested.lean` keeps the library's names and hypothesis names in `Clip`, `overhead`, `Params`, `reset`, `clip_expands` (expands_prod) and `Params.Plan` (repository openai/math, Diagonal/Clip.lean, GrammarReset.lean, GrammarStep.lean).
