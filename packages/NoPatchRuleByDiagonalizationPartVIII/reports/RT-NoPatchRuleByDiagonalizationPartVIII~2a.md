<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43085#issuecomment-7971292779 -->
Red team round 2 pass a (claude) of 189dded

Verdict: accepted

**Source independence:** 8 passages compared with 1 source (the header of D/GrammarStep.lean and the docstrings of Fiber, fiber, area, Plan, the heading "Iteration" and Cost there, against the openings of Layers 9, 10, 11 and 12, 9.1, 10.1, the route of 12.1 and the docstrings of `Params.Plan` and `Scale.area`); the longest shared run is four words (the title of Layer 9); largest share OAI26lib, 44 of 44 locators; contents compared with the four headed parts of D/GrammarStep.lean: Layers 9–12 follow them in order, and the order is forced by the needs lines of 10.1 (7.3), 11.3 (9.3, 9.4, 10.2), 12.1 (10.1) and 13.1 (11.5, 12.1), with Layer 13 and Layer 0 having no part of their own: independent. D/GrammarReset.lean, D/Clip.lean and D/GrammarExpand.lean could not be read in this pass (see the human reviewers); round 1 compared them.

**Research link:** 13.1 is the input (I2_φ) of the diagonal argument of NoPatchRuleByDiagonalization; its conclusion, the failure of the patch rule, is used by the formal library of OpenAI (2026) for its statements on divisor classes of surfaces over finite fields and on Ш and rank over function fields. Rests on the README Summary and OAI26lib (GrammarStep).

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): every headline is a declaration of the OpenAI mathematics collection (github.com/openai/math, unrefereed, read at commit 25d68c0), which meets the tests of published mathematics, personal mathematics (author OpenAI, not the pull request's) and importance. Field: mathematics (combinatorics of port maps), verified from the statements.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; no finding, no small correction, one format note, not blocking. The twelve remarks of round 1 are repaired at this head and no repair introduced an error. Every statement and Check of the README was recomputed again, the six theorems of the Lean file were tested as typed on their boundary cases, and every supplier section that can be opened was opened at its head. Two matters are for the human reviewers: the fifty-eight citations of the planned NoPatchRuleByDiagonalizationPartVII (settled as not actionable in an earlier repair, not re-raised) and the licence of the formal library the Lean file follows.

Source independence: 8 passages compared with 1 source (the header of D/GrammarStep.lean and the docstrings of Fiber, fiber, area, Plan, the heading "Iteration" and Cost there, against the openings of Layers 9, 10, 11 and 12, 9.1, 10.1, the route of 12.1 and the docstrings of `Params.Plan` and `Scale.area`); the longest shared run is four words (the title of Layer 9); largest share OAI26lib, 44 of 44 locators; contents compared with the four headed parts of D/GrammarStep.lean: Layers 9–12 follow them in order, and the order is forced by the needs lines of 10.1 (7.3), 11.3 (9.3, 9.4, 10.2), 12.1 (10.1) and 13.1 (11.5, 12.1), with Layer 13 and Layer 0 having no part of their own: independent. D/GrammarReset.lean, D/Clip.lean and D/GrammarExpand.lean could not be read in this pass (see the human reviewers); round 1 compared them.

Research link: 13.1 is the input (I2_φ) of the diagonal argument of NoPatchRuleByDiagonalization; its conclusion, the failure of the patch rule, is used by the formal library of OpenAI (2026) for its statements on divisor classes of surfaces over finite fields and on Ш and rank over function fields. Rests on the README Summary and OAI26lib (GrammarStep).

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): every headline is a declaration of the OpenAI mathematics collection (github.com/openai/math, unrefereed, read at commit 25d68c0), which meets the tests of published mathematics, personal mathematics (author OpenAI, not the pull request's) and importance. Field: mathematics (combinatorics of port maps), verified from the statements.

## Findings

None.

## The repairs of round 1

Round 1 raised no finding; its two passes raised eight small corrections and eight format notes, twelve distinct items. Each is checked at this head.

| round 1 item | state at this head | witness |
| --- | --- | --- |
| a/C01 = b/C01: the environment-socket theorem in the Lean file | repaired | `envSocket` and `realises_envSocket_iff` occur nowhere in the README or the Lean file; the module docstring lists four bullets (13.1 with 13.2, 2.3, 4.4 with 4.3, 12.1); 0.1 keeps its statement, route, two Checks and locator; `PortMap.env`, `PortMap.Passes` and `PortMap.Realises` stay and are used by `PanelCertificate`, `SeparatorScheme` and `Assembles` |
| a/C02: "no statement is unconditional in the classes" | repaired | Scope, last paragraph: "No statement here discharges a class: 13.1, 13.2 and the sections that say "given (PC)", "given (OL)" or "given (SR)" (Layer 2 says it in its setting) take the classes as hypotheses." |
| a/C03 = b/N05: where the classes enter | repaired | Check of 13.1: "(PC) in Layer 2 (2.1–2.3), 11.3 and 11.5; (OL) … in 7.1, 7.4, 9.2–9.4, 11.3 and 11.5; (SR) … in 9.1–9.4, 11.3 and 11.5; (CS) … in 13.1 and 13.2, which take all four". Recounted section by section: 2.1–2.3 (PC, by the layer's setting); 7.1, 7.4 (OL); 9.1 (SR); 9.2(i) (OL), 9.2(ii), 9.3, 9.4 (OL, SR); 11.3, 11.5 (PC, OL, SR); 13.1, 13.2 (all four); no other section names a class in its statement. "And no others" is true |
| a/C04 = b/C02: "planned" DivisorClassesOnSurfacesOverFiniteFields | repaired | Summary: "the two statements of DivisorClassesOnSurfacesOverFiniteFields"; that roadmap is an open roadmap and stands before this one in the merge order |
| a/C05: the Numbering convention | repaired | "The planned NoPatchRuleByDiagonalizationPartIX and NoPatchRuleByDiagonalizationPartX cite this part by paragraph and lettered clause. In such a citation, §N means Layer N and §N(x) its section N.m …". The dictionary was checked against the filed text, section by section (§1(a)–(e) ↔ 1.1–1.5, §2(a)–(b) ↔ 2.1–2.2, …, §11(a)–(e) ↔ 11.1–11.5, §12 ↔ 12.1, §13 ↔ 13.1), and what was filed for Parts IX and X does cite "Part VIII §2(b)(i)", "§12" and "§13" |
| a/N01: the message bounds of 2.1 | repaired, and the new Check is true | Check of 2.1: at K = 1, w = 1 four records of heat 1 satisfy the record clause (0 ≤ 2 at h = 0, 4 ≤ 4 at h = 1) and 16·4 = 2^6 > 2^4; at K = 0, w = 4 the exponents are (K+1)w + 4 = 8 = (K+1)·2w; at heat 0, w + 3 ≤ 2w from w = 3 with equality there |
| a/N02: 6.1 needs the monotonicity of smallness | repaired | needs line of 6.1, the Dependencies of Layer 6 and the §3.2 entry of the contracts all name NoPatchRuleByDiagonalization §3.2 |
| b/C03: the Check of 12.1 rests on the planar roadmap | repaired | needs line of 12.1 and the Dependencies of Layer 12 name PlanarPricesInPositiveCharacteristic §2.2; its (e) reads "one may take K = 1025^(32768a)·(8a + 1)" at the open head |
| b/N01: 12.1 among the headlines | repaired | Summary, last paragraph, states 12.1 with the hypotheses of `plan_eventually` (a = 2^(p+1), the expansion clause at all large widths; for all z, t, σ) |
| b/N02: 13.1 and 13.2 both stated | no change was asked; none made | — |
| b/N03: 1.5(iii) for decks | repaired | "for kits with heat or decks U_i and U′_i"; the uses in 1.5(iv), 9.3 and 11.4 (full kit onto deck, trimmed kit onto kit) are now covered |
| b/N04: forward pointers in the API bullets | repaired in part, as the repair says | 1.2: "Every rule of a ready deck is small at width 1000(K + 1)·2w … when K is the cap of parameters (5.1), this width is bits(w)" (true: bits(w) = F·2w = 1000(K+1)·2w); 1.1 and 1.3 keep their pointers, which name where the fact is proved |
| b/N06: the opening of Layer 6 | repaired | the opening now starts from the bounds the layer proves; its two cases agree with 6.3(i) and (ii) (heat K exactly when low_w(e) = 1 or high_w(e) = 1) |

No sentence changed by the repair asserts anything false; the changed sentences are in the adversarial table below (rows 1.2, 1.5, 2.1, 6.1, 12.1, 13.1).

## N01 — Three needs lines omit a definition their own statement uses

The statement of 2.2(v) and the definition of 6.4 say "ready at (w, Z, A)", which 1.2 defines, and the needs lines of 2.2 and 6.4 do not list 1.2; the statement of 2.3 uses "well", "ready" and "overhead" (1.1, 1.2, 1.3) and lists only 2.1 and 2.2. No order changes (all three are earlier sections, reached through 2.1, 2.2 and 6.1); adding 1.2 to 2.2 and 6.4, and 1.1, 1.2 and 1.3 to 2.3, with the same words in the three Dependencies paragraphs, would let each statement be read from its own needs line.

## Headline theorems and the Lean file

| headline (README Summary) | section | in `Suggested.lean` |
| --- | --- | --- |
| The compression input | 13.1, 13.2 | `compression_input`, `compression_every_t` |
| One round on a bundle | 9.3, 9.4 | not stated; the module docstring names it and what it lacks (correct catalogs and their outputs: descriptors with chosen layouts, windows and substitution, alternatives, the expanded deck). These are the catalog construction of another roadmap, not a few simple definitions: accepted |
| Clipping | 4.4, 4.3 | `clip_expands`, `clip_dyadic` |
| The reset | 2.3 | `reset` |
| The plan at large scales (the threshold of 13.1) | 12.1 | `plan_eventually` |

Six theorems, each with `sorry` in its body; 84 definitions and structures, each with a real body and each used by one of the six statements (probe: `Kit.Well`, `CutDeck.Ready`, `overhead` ← `reset`; `Clip` ← the two clipping theorems; `Params.q` … `Params.Plan`, `ExpansionClause`, `Scale.area`, `Scale.width`, `dim` ← `plan_eventually`; the rest ← `PatchRule`, `CompressionProperty` and the four classes). No padding: no declaration follows by one tactic, mirrors a Check or computes a value. No `set_option`, no `lemma`, no sorry'd datum, no `True` placeholder, no hypothesis containing its conclusion, no `#eval` or `#print`. The seven imports are modules that exist at the pinned Mathlib (`Mathlib/Basic/Real/Basic.lean` included, opened at the pin); nothing is imported from Tau Ceti or another roadmap. Every backticked name of the README is declared in the file and every declared name occurs in the README (compared name by name, 90 of 90). No Lean was run in this pass; the types compared are the elaborated types of the 90 declarations as produced for this head, in which no declaration has lost a binder (`reset` carries (PC), `U.Assembles`, 1 ≤ b, `[Fintype Δ]`, well, 4 ≤ w, b ≤ A, the scheme and the overhead bound).

## Declarations of `Suggested.lean` (90)

Context: one namespace; `open Classical Filter`; section variables only inside `Scale` (s), `PortMap` ({V} G), `Sockets` ({R κ V}), `Kit` ({b Δ} U), `Deck` ({b Δ} L), `CostGate` ({Δ} Γ), `Slab` ({b} S), `Params` (P), each mentioned by every declaration of its section. Values are those computed in this pass.

| declaration | README | instances and values | result |
| --- | --- | --- | --- |
| `Reading`, `Reading.weight`, `Reading.modulus` | Conventions; base §1.1 | ω(−1) = 1/2 dyadic, 0 modulo 2; μ = 2 in both; ω(0) = 1 | agree |
| `Reading.Expands` | base §1.1 | 4 as ((0,1),(0,0)) modulo 3: 4 ≡ 1; empty family: x = 0 dyadic, m ∣ x modulo m | agrees |
| `Reading.Near`, `err` | base §1.2 | 2^(−25) is err(1)-near 0 (z = 0); 3/2 is not err(2)-near 0 modulo 2 (distance 1/2 > 1/4) | agree |
| `Scale`, `Scale.B`, `Scale.N`, `Scale.D` | base §1.3 | f = 10^5000, T = 2^(4·10^5000): T^f = 2^(4·10^10000) < 2^T, so the type is inhabited; L = B(10⁶) as the base roadmap's Conventions say | agree |
| `PortMap`, `PortMap.Connected` | base Layer 2 | empty map connected (vacuous); relation symmetric by the involution | agree |
| `wedge`, `area`, `totalArea` | base Conventions | unit square (1,0),(0,1),(−1,0),(0,−1): area 2; order 0,2,1,3: 0 | agree |
| `PortMap.IsFlow`, `PortMap.IsDisk`, `PortMap.LiftsOpenly` | base §2.1 | one vertex, four stubs, b = [(v,0)]: only the zero flow, both areas 0: a disk; S = {port 0, port 2}: flow (x, 0, −x, 0), total area wedge(x, −x) = 0 = area(x, −x) | agree |
| `PortMap.IsPanel`, `IsRootMark` | base §2.1 | b = 1, one vertex with four stubs and terminal 0: connected, r(0) = v, stub at port 0, disk: a panel; b = 0 allowed (r empty), unused here since every use has b ≥ 1 | agree |
| `PortMap.LimitedBy`, `PortMap.IsConnectedPartition`, `PortMap.SparseUpTo` | planar roadmap §2.2 | singletons on any map: at most 4#V arcs ≤ 200(#s + k); empty map sparse up to every k | agree |
| `PortMap.IsCut` | base §2.3 | K = 0 on a nonempty map: no cut (block of v has ≥ 1 vertex), so `SeparatorScheme A ρ 0` is empty for A ≥ 1; empty map: the empty cut, 0 ≤ 0 + K·k | agrees |
| `PortMap.env`, `PortMap.Passes` | planar roadmap §2.2 | stub records (c v, i) at i, as "(v′, i′) = (v, i) at a stub"; empty map: the empty labelling passes every test | agree |
| `PanelCertificate` | Conventions; planar §2.2(d) | three clauses in the order of the README; M = 0 forces no letter and `unique` is vacuous (a panel with b ≥ 1 has a vertex); two-component map with one root: `root` on the other component excludes it, consistent with `sound` | agrees |
| `SeparatorScheme` | planar §2.2(e) | a = 0, K = 1: singletons, 0 ≤ #V + k; card bound is in `SeparatorClass`, as in the README | agrees |
| `OpenLiftClass`, `SparseMinorClass`, `PanelCertClass`, `SeparatorClass` | base §4.1 | (OL) at one vertex, S = all four stubs: port order lifts openly (area in port order on both sides); (CS): ∀ a ∃ K ≥ 1, σ ∀ M, quantifier order of the README | agree |
| `LocalRule`, `LocalRule.Small` | base §3.2 | 2 states, messages (1,1), weights ±1: small at 1, not at 0, small at 5 (monotone) | agree |
| `PortMap.partitionFunction` | base §3.2 | one vertex, leg at port 0: sum of weights of states with equal numbers at ports 1–3 and message x at port 0; zero at x beyond the width | agrees |
| `Piece`, `Piece.value` | base §3.2 | a one-vertex patch with one leg is its own piece (1 ≤ 3·1 vertices, connected, disk along its leg), exponent 0 | agree |
| `PatchRule` | base §3.2 | ∀ K ∃ M > 0 ∀ L, H > 2M ∀ᶠ w, uniform in the patch; body equal to `ExpansionClause φ K M L H w` token for token | agrees |
| `sockets`, `Balanced`, `PortMap.Realises` | base §3.3 | record with sockets (a,b),(b,a),(c,c),(d,d): balanced, realised by pairing 0 with 1 | agree |
| `Assembles`, `IsConfiguration` | base §§3.3, 3.4 | nonempty V, at most one root; a configuration has exactly one root, so no repeated record and finitely many configurations | agree |
| `Kit`, `Kit.Assembles`, `Kit.IsConfig`, `Kit.cost`, `Kit.weightOf` | base §§3.3, 3.4 | one-vertex slab kit: {(v, y₁)} at x = 0 with weight 1, cost 0 | agree |
| `Kit.Refines` | Part VII §3.1 as filed | keeps terminal, bit, charge, heat, weight; reverse sockets to reverse sockets; ∃! lift of every configuration at every x | agrees |
| `Deck`, `Deck.Assembles`, `Deck.IsStructConfig`, `Deck.fullKit` | base §3.3 | deck of Check 1.5(iv): full-kit socket ((2,0),(2,1)) at port 2 is not its own reverse: no configuration above {r} | agree |
| `CutDeck` | Part VII §9.1 as filed | `peer_fst` and `guarantee` (names injective, parts a cut of shrink ρ and block size K) on realised structural configurations | agrees |
| `CostGate`, `CostGate.Accepts`, `CostGate.coeff` | base §3.4 | Γ₀ (slope 1, limit 0): accepts (j, 0) iff j ≤ 0, coefficient ω(j); rejects (1, 0) | agree |
| `bundleValue` | base §3.4 | I empty: one tuple, value κ(j, 0); finite sum for assembling kits (a configuration is a set of records) | agrees |
| `Slab`, `Slab.value`, `Slab.Within` | base §3.4 | one vertex, states of weights 1, −1 and bits 0, 1: S(0) = 1, S(1) = −1; a state with message (0,1) at a stub drops out | agree |
| `HasCompression`, `CompressionProperty` | base §3.4 | #Δ ≤ B(1), ∣g∣ ≤ 1, ∣l∣ ≤ D, records and keys ≤ 2^(B(t+100)), charges ≤ 2^(B(1)), err(N·B(z)·B(1)), records ≤ N·B(z)·B(1), exponent in [−D, 0]; A empty: trivially true | agree |
| `Kit.Well` | 1.1 | heats 0,1,1,1 at w = 1: 1 ≤ 2, 4 ≤ 4: well in the record clause with 4 > 2^w records | agrees |
| `CutDeck.Ready` | 1.2 | K = 0: clause reads 1 ≤ 2^w; K ≥ 1: #records ≤ 2^w − 2 | agrees |
| `overhead` | 1.3 | (1,0,0,0,0): ℓ = 2^1002, value 2^5018 + 2; K = 0: 1 | agrees |
| `reset` | 2.3 | K = 0 with b ≥ 1: hypothesis hS is empty (no scheme of block size 0 on one vertex), statement vacuous; K = 1, overhead ≥ 2^5018 + 2 forces w ≥ 5019 ≥ 4; label count (b+1)·2(K+1)(2Z+1)^#Δ(A+b+2)^1000(A+2)^σ ≤ ℓ by b ≤ A; tiles ≤ ℓ(4ℓ)^4 | true as typed, same generality |
| `Clip` | 4.1 | I empty: −LwN ≤ d ≤ 0; modulo m (all e = 0, Lw ≥ 1): holds iff −LwN ≤ d | agrees |
| `clip_dyadic` | 4.3 | N = 0: I empty, d = 0 gives 1 = 1, d < 0 gives 2^d ≤ 1 = err(0); C = 0: every dropped term has modulus ≤ 1 = err(0); B = 2, C = 2, L = 2 (hypothesis violated): 3/2 dropped, not near; L = 64: kept, exact | true as typed |
| `clip_expands` | 4.4 | modulo 3: 4·5 = 20, kept sum 2, 18 ≡ 0; d < 0 modulo m: both sides 0; d = 0: all tuples kept, difference divisible by m | true as typed |
| `Params`, `Params.q`, `Params.beta`, `Params.gamma`, `Params.F`, `Params.C`, `Params.lam`, `Params.eta`, `Params.depth` | 5.1 | (2,1,0): 16, 1536, 3072, 2000, 28004, 688275456, 4228764401664; (1,1,0): 8, 384, 768; 2M < λ ≤ η | agree |
| `ExpansionClause` | 6.2 | modulo m, W ≥ 1, λ′, η′ > 2M: (−λ′ + M)W < 0 < η′W | agrees |
| `Params.buffer` | 7.3 | buffer(B(t+13)) = K·q^K + γ + 2(η + M)·B(t+13) | agrees |
| `Scale.area`, `Scale.width`, `dim`, `Params.cap`, `Params.quota` | 10.1 | width(T) = 2^(12T)·B(t+1) = B(t+13); quota(r) = a·quota(r+1) for r < T; quota(T) = N·B(z)·B(1); truncated T − r only for r > T, where a^0 = 1 | agree |
| `Params.Plan` | 10.1 | eleven conjuncts in the order (1)–(11); (8) at 2W for every W ≥ B(t+1); (11) at K = 1, t = 0: fails at T = 8 (412.7 > 256), holds at T = 9 (464.3 ≤ 512) | agrees |
| `plan_eventually` | 12.1 | each of (2)–(11) rechecked from its sufficient condition (below, row 12.1); the hypothesis at W gives (8) at 2W ≥ W ≥ B(1) ≥ W₀ | true as typed |
| `compression_input` | 13.1 | route 13.1; t ≥ 100 kept in `CompressionProperty` | agrees |
| `compression_every_t` | 13.2 | t = 0 admitted; `compression_input` is its case t ≥ 100 | agrees |

## Targets of the README (44 sections): the adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.1 environment sockets | one vertex, ports 0, 1 paired; keys without ports | sockets ((λ,0),(λ,1)), ((λ,1),(λ,0)), ((λ,2),(λ,2)), ((λ,3),(λ,3)) distinct; without ports the four-stub vertex and the paired one both carry (λ,λ) four times | iff holds; ports needed | none |
| 1.1 well | heats 0,1,1,1, w = 1 | 1 ≤ 2, 4 ≤ 4, 4 > 2 | Check true | none |
| 1.2 ready; API bullet | K = 0; (2,1,0), w = 1 | 1 ≤ 2^w; bits(1) = 4000 = 1000·2·2 | true | none |
| 1.3 overhead | (1,0,0,0,0); K = 0; monotone in A, Z, d | 2^5018 + 2; 1; every factor nondecreasing | true | none |
| 1.4 volume, bill, budget | I empty; q = 0 | volume 0, bill 0, exponent j: budgeted iff Γ rejects (j,0) or P(j); 0^0 = 1, heat-1 record has mass_0 = 0 | Checks true | none |
| 1.5 accounting | (iii) full kit onto deck; (v) N = 0; (v) general; (iv) deck with a blocked stub | masses and charges kept record by record; one tuple = 2^0; (2^w)^(N + #I) ≤ 2^(2wN) with #I ≤ Σb ≤ N; weight 0, no lift, volume_1 = 1 > 0 | true; nonzero weight needed in (iv) | none |
| 2.1 reset deck; Check | K = 1, w = 1; K = 0, w = 4; heat 0 at w = 3 | 64 > 16; 2^8 = 2^8; 2^6 = 2^6 | true | none |
| 2.2 tiles | (ii) two copies of a rooted tile; V empty; (v) label count | disconnected, names equal: not a panel; empty family realised, not a panel for b ≥ 1; (b+1) ≤ (A+1), (A+b+2) ≤ (2A+2) | true; both hypotheses of (ii) needed | none |
| 2.3 reset theorem | K = 0 | no separator scheme of block size 0 for A ≥ 1: vacuous | true | none |
| 3.1 kit of a slab | one vertex, two states; message (0,1) at a stub | S(0) = 1, S(1) = −1; socket (((v,2),0),((v,2),1)) not self-reverse, S(1) = 0 | true | none |
| 3.2 initial gate | j = 1; I empty; q = 0 | Γ₀ rejects (1,0): 0 against 2·ΠS dyadic; both sides ω(j); mass of a heat-0 record is 1 for every q | true | none |
| 4.1 Clip | I empty | −LwN ≤ d ≤ 0 | true | none |
| 4.2 clipping lemma | I = {1}, N = B = L = w = 1, d = 0, e = −5; tail | Clip holds, d + e = −5 < −2; [2BLw ≤ e]·2BLw ≤ e + Lw in both cases, sum ≤ 2LwN | true; e ≥ −Lw needed | none |
| 4.3 dyadic clipping | d < −LwN; the grouped tail; B = 2, C = 2, L = 2 | 2^(d + CwN) ≤ 2^(−CwN) by L ≥ 2C; low part ≤ 2^(2Cw − 4B(C+2)w) ≤ 2^(−2B(C+2)w); group ≤ 2^(N(Cw+1) − 2N(C+2)w) ≤ 2^(−CwN − N) since 2N ≤ 4Nw; 3/2 not err(2)-near 0 | true; 8B(C+2) ≤ L needed | none |
| 4.4 every reading | modulo 3, x = (4, 5), d = 0; d < 0 | 20 − 2 = 18; both weights 0 | true | none |
| 5.1 parameters | (2,1,0); (1,1,0) | as in the declaration table | true | none |
| 5.2 sound gates | Γ₀; a compression's gate | accepted pairs have c(τ) + j ≤ 0 | true | none |
| 5.3 extended gate | N = 0; slope +1 at neg | accepts at neg iff ex ≥ 0; with +1: c(τ) = −3, j = −4 accepted with ex = −7 | sign pinned | none |
| 5.4 tariff lemma | Δ = {τ}, c(τ) = −3, m = 2, e = −1, w = 1, N = 5, j = 1; w = 0, N = 1 | tariff (−3; 2, 3, 0, −4); five conditions −2 ≤ 0, 2 ≤ 5, 2 ≤ 10λ, 0 ≤ 5, −3 ≤ 0; ex = −3 = −2 − 1; limit 1 at vol > S = 0 | true; w ≥ 1 needed in (iii) | none |
| 6.1 bounded alternatives | monotonicity of smallness | (K+1)·2w ≤ 1000(K+1)·2w | true | none |
| 6.2 expansion clause | modulo m, W ≥ 1 | (−λ′ + M)W < 0 < η′W | true | none |
| 6.3 alternatives | cooled: q·q^(h∸1) ≤ q^h + q at h = 0 (q ≤ 1 + q) and h ≥ 1; the 1,029 cases recounted as 3·7³; five cold records, a = 1; fresh: heat-0 window | terms ≥ 1: qK = (K+1)·4aK; a positive heat: q ≤ mass; 20 > 17; e > −λw ≥ (−λ + M)·2w as λ ≥ 2M; 4a·12K·q^K = β | true | none |
| 6.4 correct catalogs | charges depend on Γ through τ only | tariff(cost(d), mass_q(d), e(α)) | true | none |
| 7.1 sizes | — | Σ size(α) ≤ 12·Σ size(d) = 12·#back(u) ≤ 12A | true | none |
| 7.2 records | h = 0 | 2^w·2^(4w)·2^w = 2^(6w); 6 + 2000 ≤ 4096 | true | none |
| 7.3 charges | each coordinate of the tariff | KZ, KZ, K·q^K ≤ Z, γ ≤ Z, KZ + (η+M)·2w ≤ (K+1)Z | true | none |
| 7.4 output well | — | (K, 4096w, (K+2)Z, 12A) from 7.1–7.3 | true | none |
| 7.5 factor bound | n ≤ 12K | 2^(F·2w·12K) ≤ 2^(C·2w), C − 12KF = 2F + 4 | true | none |
| 8.1 joint value | (2,1,0) | 2F + 4 = 4004 ≤ 28004; 2^(2F·2wN)·2^(−C·2wN) ≤ 2^(−4·2wN) | true | none |
| 8.2 joint shrink | — | 4a·Σm′ ≤ 3N + N/2 + N/2 | true | none |
| 9.1 fibre estimate | — | parts ≤ volume ≤ N; boundary data ≤ 2^(2·bits(w)·N); hypotheses of 8.1 met one by one | true | none |
| 9.2 acceptance, volume | (i) without (SR); (ii) | 5.4(ii) alone; 8.2 with Σt = Σb | true | none |
| 9.3 budget | a = 1 | N ≤ N′: no drop | true | none |
| 9.4 bundle values | I empty; general | κ_Γ(j,0) against κ_(Γ⁺)(j,0): differ only for j < −λ·2w·N, by 2^j < 2^(−2N); 2^(2wN)·2^(−8wN) ≤ 2^(−2N) | true | none |
| 10.1 plan | unfolded (3), (5), (6), (9)–(11); counts 5,184, 604, 333 | as in the declaration table; 3·3·6·4·3·8 = 5,184; 624 − 20 = 604; 351 − 18 = 333 | true | none |
| 10.2 schedule lemma | r = T; r > T | quota(T) = N·B(z)·B(1); the plan's bounds asked for r ≤ T only | true | none |
| 11.1 stages | P_0, P_r | as the library's stage (true at 0, e ≥ −D after) | true | none |
| 11.2 initial stage | — | B(p)·2^(B(t)) ≤ 2^(B(t+1)) is (3); (Σb)·B(p) ≤ N·B(z)·B(p) ≤ quota(0) | true | none |
| 11.3 advance | error step at quota(r+1) = 1 | 2^(−Q) + 2^(−2Q) ≤ 2^(−(Q−1)); #Δ + 4 ≤ dim(r+1); w ≥ 12K ≥ 12 ≥ 4 | true | none |
| 11.4 final stage | T ≥ 1 | P_T is e ≥ −D; sizes by (10), (11); #Δ ≤ dim(T) ≤ B(1) | true | none |
| 11.5 compression under the plan | — | b_x ≤ #V ≤ B(p) ≤ area(r) | true | none |
| 12.1 plan at large scales | each condition; the separator constant | (3): pT + 1 ≤ T² + 1 ≤ 2^T for T ≥ max(p, 5); (5), (10): ≤ B(t+14); (6): degree 15 (13 with another bracketing) ≤ 1000; log₂(1025^786432·193) = 7865435.0416, about 2.37·10^6 decimal digits; 37T > 2K·log K gives T > K for K ≥ 2^19 | true | none |
| 13.1 compression input | λ > 2M, η ≥ λ | λ ≥ 2M + 1; η = 2γλ ≥ λ | true | none |
| 13.2 every t | t = 0 | width B(0) = 1: at most two states, messages in {0,1}² | true | none |

Checks tested: 48 (the 47 of round 1 and the new Check of 2.1); none false, vacuous or a restatement of a definition.

## Supplier citations of the needs lines

Every section of the README is new, so every needs-line citation of another roadmap is listed. NoPatchRuleByDiagonalization §§1.1–1.3, 2.1, 2.3, 3.2–3.4, 4.1 and 4.3, PlanarPricesInPositiveCharacteristic §2.2 and NoPatchRuleByDiagonalizationPartII §3.3 were opened at the heads named.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | NoPatchRuleByDiagonalization §3.3 | open head 665c444 | yes | sockets, reverse, realisation with (a)(i)–(ii), kits with heat, the assembly condition, decks and full kits |
| 0.1 | PlanarPricesInPositiveCharacteristic §2.2 | open head 031ad26 | yes | environments of a labelling, with (v′, i′) = (v, i) at a stub |
| 1.1 | NoPatchRuleByDiagonalization §3.3 | open head 665c444 | yes | sockets, reverse, realisation with (a)(i)–(ii), kits with heat, the assembly condition, decks and full kits |
| 1.1 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations at x, costs, weights, cost gates, κ_φ, bundle values, slabs within size and width, compressions with their size conditions, CP_φ |
| 1.2 | NoPatchRuleByDiagonalization §3.2 | open head 665c444 | yes | local rules, smallness at a width (monotone in the width), partition functions at legs, pieces for s legs, PR_φ with its expansion clause |
| 1.2 | NoPatchRuleByDiagonalizationPartVII 9.1 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | cut decks with rate and cap |
| 1.4 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations at x, costs, weights, cost gates, κ_φ, bundle values, slabs within size and width, compressions with their size conditions, CP_φ |
| 1.4 | NoPatchRuleByDiagonalizationPartVII 1.1 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | unweighted kits, structural configurations, masses |
| 1.5 | NoPatchRuleByDiagonalization §3.3 | open head 665c444 | yes | sockets, reverse, realisation with (a)(i)–(ii), kits with heat, the assembly condition, decks and full kits |
| 1.5 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations at x, costs, weights, cost gates, κ_φ, bundle values, slabs within size and width, compressions with their size conditions, CP_φ |
| 1.5 | NoPatchRuleByDiagonalizationPartVII 2.1 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | projections |
| 1.5 | NoPatchRuleByDiagonalizationPartVII 2.2 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | projections keep cost, mass and size of configurations |
| 1.5 | NoPatchRuleByDiagonalizationPartVII 3.3 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | trimming: at most 8·#records keys, a refinement by the identity |
| 1.5 | NoPatchRuleByDiagonalizationPartVII 4.1 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | the projection of a full kit onto its deck |
| 1.5 | NoPatchRuleByDiagonalizationPartVII 4.2 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | aggregate weights; a nonzero weight gives a configuration above |
| 1.5 | NoPatchRuleByDiagonalizationPartVII 8.1 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | terminal observations; #m ≤ mass_q(m) for q ≥ 1 |
| 1.5 | NoPatchRuleByDiagonalizationPartVII 8.2 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | the count (m + 2)^(n + #I) of families of multisets |
| 2.1 | NoPatchRuleByDiagonalization §3.2 | open head 665c444 | yes | local rules, smallness at a width (monotone in the width), partition functions at legs, pieces for s legs, PR_φ with its expansion clause |
| 2.1 | NoPatchRuleByDiagonalization §3.3 | open head 665c444 | yes | sockets, reverse, realisation with (a)(i)–(ii), kits with heat, the assembly condition, decks and full kits |
| 2.1 | NoPatchRuleByDiagonalization §4.1 | open head 665c444 | yes | (OL), (SR), (PC), (CS) as named statements, the statements (a), (b), (d), (e) of the planar roadmap |
| 2.1 | NoPatchRuleByDiagonalizationPartVII 3.2 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | the four-port recoding, numbers below 16·#X and below 8·#P on P |
| 2.1 | NoPatchRuleByDiagonalizationPartVII 9.1 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | cut decks with rate and cap |
| 2.1 | PlanarPricesInPositiveCharacteristic §2.2 | open head 031ad26 | yes | tests on environments; panel certificates (d); separator schemes (e) |
| 2.2 | NoPatchRuleByDiagonalization §2.1 | open head 665c444 | yes | flows, disks, open lifts along a list; panels with b terminals (each terminal at exactly one vertex, port 0 a stub) |
| 2.2 | NoPatchRuleByDiagonalization §2.3 | open head 665c444 | yes | cuts of shrink a and block size K for names: connected blocks, a vertex named by the key, at most K vertices, a·c(κ) ≤ #V + K·k |
| 2.2 | NoPatchRuleByDiagonalization §3.3 | open head 665c444 | yes | sockets, reverse, realisation with (a)(i)–(ii), kits with heat, the assembly condition, decks and full kits |
| 2.2 | NoPatchRuleByDiagonalizationPartVII 1.1 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | unweighted kits, structural configurations, masses |
| 2.2 | NoPatchRuleByDiagonalizationPartVII 2.1 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | projections |
| 2.2 | NoPatchRuleByDiagonalizationPartVII 2.4 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | the unique-lift criterion |
| 2.2 | NoPatchRuleByDiagonalizationPartVII 3.1 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | refinements; refined kits have equal bundle values |
| 2.2 | NoPatchRuleByDiagonalizationPartVII 3.2 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | the four-port recoding, numbers below 16·#X and below 8·#P on P |
| 2.2 | NoPatchRuleByDiagonalizationPartVII 9.1 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | cut decks with rate and cap |
| 2.2 | PlanarPricesInPositiveCharacteristic §2.2 | open head 031ad26 | yes | the three clauses of (d) and the two of (e) |
| 2.3 | NoPatchRuleByDiagonalization §4.1 | open head 665c444 | yes | (OL), (SR), (PC), (CS) as named statements, the statements (a), (b), (d), (e) of the planar roadmap |
| 3.1 | NoPatchRuleByDiagonalization §2.1 | open head 665c444 | yes | flows, disks, open lifts along a list; panels with b terminals (each terminal at exactly one vertex, port 0 a stub) |
| 3.1 | NoPatchRuleByDiagonalization §3.2 | open head 665c444 | yes | local rules, smallness at a width (monotone in the width), partition functions at legs, pieces for s legs, PR_φ with its expansion clause |
| 3.1 | NoPatchRuleByDiagonalization §3.3 | open head 665c444 | yes | sockets, reverse, realisation with (a)(i)–(ii), kits with heat, the assembly condition, decks and full kits |
| 3.1 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations at x, costs, weights, cost gates, κ_φ, bundle values, slabs within size and width, compressions with their size conditions, CP_φ |
| 3.1 | NoPatchRuleByDiagonalizationPartVII 1.1 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | unweighted kits, structural configurations, masses |
| 3.1 | NoPatchRuleByDiagonalizationPartVII 5.1 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | transfer between two placements of one multiset |
| 3.1 | NoPatchRuleByDiagonalizationPartVII 5.2 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | socket counts in a balanced multiset |
| 3.2 | NoPatchRuleByDiagonalization §1.1 | open head 665c444 | yes | readings, ω_φ, μ_φ, expansion; the one-term expansion (0, x) in both readings |
| 3.2 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations at x, costs, weights, cost gates, κ_φ, bundle values, slabs within size and width, compressions with their size conditions, CP_φ |
| 4.3 | NoPatchRuleByDiagonalization §1.2 | open head 665c444 | yes | ε-nearness and the calculus (b)(i)–(iv): (ii) sums of at most 2^k terms with k + l ≤ n, (iii) c < a, c < b |
| 4.4 | NoPatchRuleByDiagonalization §1.1 | open head 665c444 | yes | readings, ω_φ, μ_φ, expansion; the one-term expansion (0, x) in both readings |
| 4.4 | NoPatchRuleByDiagonalization §1.2 | open head 665c444 | yes | ε-nearness and the calculus (b)(i)–(iv): (ii) sums of at most 2^k terms with k + l ≤ n, (iii) c < a, c < b |
| 5.2 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations at x, costs, weights, cost gates, κ_φ, bundle values, slabs within size and width, compressions with their size conditions, CP_φ |
| 5.3 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations at x, costs, weights, cost gates, κ_φ, bundle values, slabs within size and width, compressions with their size conditions, CP_φ |
| 5.4 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations at x, costs, weights, cost gates, κ_φ, bundle values, slabs within size and width, compressions with their size conditions, CP_φ |
| 6.1 | NoPatchRuleByDiagonalization §3.2 | open head 665c444 | yes | local rules, smallness at a width (monotone in the width), partition functions at legs, pieces for s legs, PR_φ with its expansion clause |
| 6.1 | NoPatchRuleByDiagonalizationPartVII 9.2 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | descriptors, their windows, ports, open lift along the ports |
| 6.1 | NoPatchRuleByDiagonalizationPartVII 12.1 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | alternatives and catalogs |
| 6.2 | NoPatchRuleByDiagonalization §1.1 | open head 665c444 | yes | readings, ω_φ, μ_φ, expansion; the one-term expansion (0, x) in both readings |
| 6.2 | NoPatchRuleByDiagonalization §3.2 | open head 665c444 | yes | local rules, smallness at a width (monotone in the width), partition functions at legs, pieces for s legs, PR_φ with its expansion clause |
| 6.3 | NoPatchRuleByDiagonalization §1.1 | open head 665c444 | yes | readings, ω_φ, μ_φ, expansion; the one-term expansion (0, x) in both readings |
| 6.3 | NoPatchRuleByDiagonalization §3.2 | open head 665c444 | yes | local rules, smallness at a width (monotone in the width), partition functions at legs, pieces for s legs, PR_φ with its expansion clause |
| 6.3 | NoPatchRuleByDiagonalizationPartII §3.3 | open head 43e69c7 | yes | windows with ports; W′ substitutes for W when neither has a terminal, W lifts openly along its ports and W′ is a disk along its own; 3.3(a) keeps panels |
| 6.3 | NoPatchRuleByDiagonalizationPartVII 8.1 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | terminal observations; #m ≤ mass_q(m) for q ≥ 1 |
| 6.3 | NoPatchRuleByDiagonalizationPartVII 9.2 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | descriptors, their windows, ports, open lift along the ports |
| 6.3 | NoPatchRuleByDiagonalizationPartVII 9.3 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | 1 ≤ size(d) ≤ K, k(d) ≤ 4·size(d), k(d) ≥ 1 without terminal, at most (#records + 1)^K descriptors |
| 6.3 | NoPatchRuleByDiagonalizationPartVII 11.4 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | the factorised weight and the count 2^(2l·Σk) of boundaries |
| 6.3 | NoPatchRuleByDiagonalizationPartVII 12.1 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | alternatives and catalogs |
| 6.4 | NoPatchRuleByDiagonalizationPartVII 12.1 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | alternatives and catalogs |
| 7.1 | NoPatchRuleByDiagonalization §4.1 | open head 665c444 | yes | (OL), (SR), (PC), (CS) as named statements, the statements (a), (b), (d), (e) of the planar roadmap |
| 7.1 | NoPatchRuleByDiagonalizationPartVII 11.1 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | exhibits exist given (OL) |
| 7.1 | NoPatchRuleByDiagonalizationPartVII 11.2 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | the sums of sizes, terminals, masses and costs over an exhibit |
| 7.1 | NoPatchRuleByDiagonalizationPartVII 12.3 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | the map back |
| 7.1 | NoPatchRuleByDiagonalizationPartVII 13.1 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | the bijection of choices with the configurations over c |
| 7.1 | NoPatchRuleByDiagonalizationPartVII 13.2 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | size, mass, cost and weight of expand(j) |
| 7.2 | NoPatchRuleByDiagonalizationPartVII 9.3 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | 1 ≤ size(d) ≤ K, k(d) ≤ 4·size(d), k(d) ≥ 1 without terminal, at most (#records + 1)^K descriptors |
| 7.2 | NoPatchRuleByDiagonalizationPartVII 12.2 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | the expanded deck and its charges |
| 7.3 | NoPatchRuleByDiagonalizationPartVII 9.3 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | 1 ≤ size(d) ≤ K, k(d) ≤ 4·size(d), k(d) ≥ 1 without terminal, at most (#records + 1)^K descriptors |
| 7.4 | NoPatchRuleByDiagonalization §4.1 | open head 665c444 | yes | (OL), (SR), (PC), (CS) as named statements, the statements (a), (b), (d), (e) of the planar roadmap |
| 7.4 | NoPatchRuleByDiagonalizationPartVII 4.1 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | the projection of a full kit onto its deck |
| 7.4 | NoPatchRuleByDiagonalizationPartVII 12.2 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | the expanded deck and its charges |
| 7.5 | NoPatchRuleByDiagonalization §3.2 | open head 665c444 | yes | local rules, smallness at a width (monotone in the width), partition functions at legs, pieces for s legs, PR_φ with its expansion clause |
| 7.5 | NoPatchRuleByDiagonalizationPartVII 9.3 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | 1 ≤ size(d) ≤ K, k(d) ≤ 4·size(d), k(d) ≥ 1 without terminal, at most (#records + 1)^K descriptors |
| 7.5 | NoPatchRuleByDiagonalizationPartVII 11.4 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | the factorised weight and the count 2^(2l·Σk) of boundaries |
| 7.5 | NoPatchRuleByDiagonalizationPartVII 12.1 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | alternatives and catalogs |
| 8.1 | NoPatchRuleByDiagonalization §1.2 | open head 665c444 | yes | ε-nearness and the calculus (b)(i)–(iv): (ii) sums of at most 2^k terms with k + l ≤ n, (iii) c < a, c < b |
| 8.1 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations at x, costs, weights, cost gates, κ_φ, bundle values, slabs within size and width, compressions with their size conditions, CP_φ |
| 9.1 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations at x, costs, weights, cost gates, κ_φ, bundle values, slabs within size and width, compressions with their size conditions, CP_φ |
| 9.1 | NoPatchRuleByDiagonalization §4.1 | open head 665c444 | yes | (OL), (SR), (PC), (CS) as named statements, the statements (a), (b), (d), (e) of the planar roadmap |
| 9.1 | NoPatchRuleByDiagonalizationPartVII 7.1 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | boundaries of a width |
| 9.1 | NoPatchRuleByDiagonalizationPartVII 11.2 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | the sums of sizes, terminals, masses and costs over an exhibit |
| 9.1 | NoPatchRuleByDiagonalizationPartVII 11.3 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | ρ·Σ k(d) ≤ #c given (SR) |
| 9.1 | NoPatchRuleByDiagonalizationPartVII 11.4 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | the factorised weight and the count 2^(2l·Σk) of boundaries |
| 9.1 | NoPatchRuleByDiagonalizationPartVII 13.1 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | the bijection of choices with the configurations over c |
| 9.1 | NoPatchRuleByDiagonalizationPartVII 13.2 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | size, mass, cost and weight of expand(j) |
| 9.2 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations at x, costs, weights, cost gates, κ_φ, bundle values, slabs within size and width, compressions with their size conditions, CP_φ |
| 9.2 | NoPatchRuleByDiagonalization §4.1 | open head 665c444 | yes | (OL), (SR), (PC), (CS) as named statements, the statements (a), (b), (d), (e) of the planar roadmap |
| 9.2 | NoPatchRuleByDiagonalizationPartVII 11.1 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | exhibits exist given (OL) |
| 9.2 | NoPatchRuleByDiagonalizationPartVII 11.2 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | the sums of sizes, terminals, masses and costs over an exhibit |
| 9.2 | NoPatchRuleByDiagonalizationPartVII 11.3 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | ρ·Σ k(d) ≤ #c given (SR) |
| 9.2 | NoPatchRuleByDiagonalizationPartVII 13.1 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | the bijection of choices with the configurations over c |
| 9.2 | NoPatchRuleByDiagonalizationPartVII 13.2 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | size, mass, cost and weight of expand(j) |
| 9.3 | NoPatchRuleByDiagonalization §4.1 | open head 665c444 | yes | (OL), (SR), (PC), (CS) as named statements, the statements (a), (b), (d), (e) of the planar roadmap |
| 9.3 | NoPatchRuleByDiagonalizationPartVII 4.1 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | the projection of a full kit onto its deck |
| 9.4 | NoPatchRuleByDiagonalization §1.2 | open head 665c444 | yes | ε-nearness and the calculus (b)(i)–(iv): (ii) sums of at most 2^k terms with k + l ≤ n, (iii) c < a, c < b |
| 9.4 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations at x, costs, weights, cost gates, κ_φ, bundle values, slabs within size and width, compressions with their size conditions, CP_φ |
| 9.4 | NoPatchRuleByDiagonalization §4.1 | open head 665c444 | yes | (OL), (SR), (PC), (CS) as named statements, the statements (a), (b), (d), (e) of the planar roadmap |
| 9.4 | NoPatchRuleByDiagonalizationPartVII 4.3 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | the bundle value regrouped over structural configurations |
| 9.4 | NoPatchRuleByDiagonalizationPartVII 13.1 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | the bijection of choices with the configurations over c |
| 10.1 | NoPatchRuleByDiagonalization §1.3 | open head 665c444 | yes | scales: 10^5000 ≤ f < T, T^f < 2^T, B(i) = 2^(iT), L = B(10⁶), N = 2^L, D = N² |
| 10.2 | NoPatchRuleByDiagonalization §1.3 | open head 665c444 | yes | scales: 10^5000 ≤ f < T, T^f < 2^T, B(i) = 2^(iT), L = B(10⁶), N = 2^L, D = N² |
| 11.1 | NoPatchRuleByDiagonalization §1.2 | open head 665c444 | yes | ε-nearness and the calculus (b)(i)–(iv): (ii) sums of at most 2^k terms with k + l ≤ n, (iii) c < a, c < b |
| 11.1 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations at x, costs, weights, cost gates, κ_φ, bundle values, slabs within size and width, compressions with their size conditions, CP_φ |
| 11.3 | NoPatchRuleByDiagonalization §1.2 | open head 665c444 | yes | ε-nearness and the calculus (b)(i)–(iv): (ii) sums of at most 2^k terms with k + l ≤ n, (iii) c < a, c < b |
| 11.3 | NoPatchRuleByDiagonalization §4.1 | open head 665c444 | yes | (OL), (SR), (PC), (CS) as named statements, the statements (a), (b), (d), (e) of the planar roadmap |
| 11.3 | NoPatchRuleByDiagonalizationPartVII 3.1 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | refinements; refined kits have equal bundle values |
| 11.4 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations at x, costs, weights, cost gates, κ_φ, bundle values, slabs within size and width, compressions with their size conditions, CP_φ |
| 11.4 | NoPatchRuleByDiagonalizationPartVII 3.1 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | refinements; refined kits have equal bundle values |
| 11.4 | NoPatchRuleByDiagonalizationPartVII 3.3 | a design on the board, not a roadmap on main or an open pull request; not opened | not checked at that text; agrees with what was filed for Part VII | trimming: at most 8·#records keys, a refinement by the identity |
| 11.5 | NoPatchRuleByDiagonalization §2.1 | open head 665c444 | yes | flows, disks, open lifts along a list; panels with b terminals (each terminal at exactly one vertex, port 0 a stub) |
| 11.5 | NoPatchRuleByDiagonalization §4.1 | open head 665c444 | yes | (OL), (SR), (PC), (CS) as named statements, the statements (a), (b), (d), (e) of the planar roadmap |
| 12.1 | NoPatchRuleByDiagonalization §1.3 | open head 665c444 | yes | scales: 10^5000 ≤ f < T, T^f < 2^T, B(i) = 2^(iT), L = B(10⁶), N = 2^L, D = N² |
| 12.1 | PlanarPricesInPositiveCharacteristic §2.2 | open head 031ad26 | yes | (e): "one may take K = 1025^(32768a)·(8a + 1)"; used by the Check only |
| 13.1 | NoPatchRuleByDiagonalization §3.2 | open head 665c444 | yes | local rules, smallness at a width (monotone in the width), partition functions at legs, pieces for s legs, PR_φ with its expansion clause |
| 13.1 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations at x, costs, weights, cost gates, κ_φ, bundle values, slabs within size and width, compressions with their size conditions, CP_φ |
| 13.1 | NoPatchRuleByDiagonalization §4.1 | open head 665c444 | yes | (OL), (SR), (PC), (CS) as named statements, the statements (a), (b), (d), (e) of the planar roadmap |
| 13.1 | NoPatchRuleByDiagonalization §4.3 | open head 665c444 | yes | (I2_φ): given (PC), (OL), (SR), (CS), PR_φ implies CP_φ; route assigned to Part VIII |
| 13.2 | NoPatchRuleByDiagonalization §3.2 | open head 665c444 | yes | local rules, smallness at a width (monotone in the width), partition functions at legs, pieces for s legs, PR_φ with its expansion clause |
| 13.2 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations at x, costs, weights, cost gates, κ_φ, bundle values, slabs within size and width, compressions with their size conditions, CP_φ |
| 13.2 | NoPatchRuleByDiagonalization §4.1 | open head 665c444 | yes | (OL), (SR), (PC), (CS) as named statements, the statements (a), (b), (d), (e) of the planar roadmap |

Prose citations outside the needs lines, opened at the same heads: NoPatchRuleByDiagonalization §4.3(b) (how the class-free inputs follow from the inputs and the classes), §§5.1(b) and 5.2 (named in Downstream consumers; the headings exist); PlanarPricesInPositiveCharacteristic §2.2(a), (b), (d), (e) and §2.4 (c_m) ("the patch rule at m implies the compression property at m"); NoPatchRuleByDiagonalizationPartII §3.2(b) (the class (OL)) and §4.3 (the class (SR)); ArithmeticTensorPricesPartII §8.1(c) ("the patch rule implies the compression property"). Each states what the README says of it. The planned NoPatchRuleByDiagonalizationPartIII §§2.4, 3.4 and 7.4 are named for comparison only; the constant read there was verified at PlanarPricesInPositiveCharacteristic §2.2(e).

## The automatic checks

Dependency check:

    depcheck: 84 roadmaps, 332 edges, 0 problem(s)

No UPWARD and no CYCLE line.

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalization (#7807 at 665c444); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7)
    sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The second result is reached because the citations of NoPatchRuleByDiagonalizationPartVII are written without the section sign, from which no edge is read; see the first bullet for the human reviewers.

## Verified sound

- Declarations read: 90 of 90 (every line of `Suggested.lean`): 6 theorems, 84 definitions and structures; each compared with its README statement and with the supplier section it restates, the theorems tested as typed on the instances of the table above.
- Targets read: 44 of 44 sections, every line of the README; every route followed step by step and every inequality in it recomputed.
- Locators verified: the 69 declaration names that the locators of 9.1–9.4, 10.1, 10.2, 11.1–11.5, 12.1, 13.1 and 13.2 give in D/GrammarStep.lean, each found as a declaration of that file (OAI26lib lines 43–723); the statements of fiber, bounds, budgeted, near, Plan, Stage, start, finish, compress, plan and stepFlavor (OAI26lib lines 143, 196, 204, 228, 289, 402, 425, 490, 514, 680, 709) agree with 9.1–9.4, 10.1, 11.1, 11.2, 11.4, 11.5, 12.1 and 13.1, hypotheses and conclusions. The locators into the other files were verified in round 1 and are unchanged; they were not reopened here. No locator in the README or the Lean file uses a line number.
- Checks tested: 48 of 48.
- Sibling citations checked: 66 needs-line citations of three open roadmaps (12 distinct sections), all found and all stating what is used; 58 needs-line citations of NoPatchRuleByDiagonalizationPartVII (27 sections) not checkable at their text; eight prose citations checked.
- Ownership: searched by object (environment sockets and the library's names for them, cut decks, the extended gate, clipping, and the names `Clip`, `reset`, `overhead`, `compression_input`, `plan_eventually`, `clip_expands`) on main and at the open heads: no second owner (the only hit is an unrelated `clip` of FiniteAffineBoundTightening, in another namespace). No declaration has the fully qualified name of a declaration of another roadmap.
- Supplier addition: one record, environment sockets, stated in this roadmap as 0.1 because its supplier is still a pull request, with the sentence saying where it belongs (NoPatchRuleByDiagonalization, Layer 3, beside its §3.3); no unit file, no gap, no "must provide". The statement is true and stated nowhere else.
- Policy: no pull-request number, date or machine path in the README or the docstrings; `theorem` only; every section has a locator and a needs line; the pull request changes only the package's folder.
- Filed text: 13 sections compared (with the scope paragraph, the conventions, the statements taken from Part VII, and "Not in this part"); departures: none.

## Filed text

Compared with the filed text of board issue 40846, §§1–13. Every statement is carried with its hypotheses, quantifier order and constants (§N(x) is section N.m, as the Numbering convention says). The citations follow the cited texts to their present names: Part I §11 is NoPatchRuleByDiagonalization §4.3; PlanarPricesInPositiveCharacteristic §1(b)(c_m) is its §2.4 (c_m); Part II §§3(d) and 5(c) are NoPatchRuleByDiagonalizationPartII §§3.2(b) and 4.3. The status "proved in the collection's Lean development" is carried by the Locator lines and the convention "Reading the library". The Check of §13 on where the classes enter is reworded after round 1 (the lists now include 11.3, 11.5 and 13.2); the counts of random instances in the Checks of §§4 and 10 are those of this package's own runs.

## Beyond the filed text

Layer 0 as a section of its own (the filed §2 has it as a route step with its locator); 13.2 (the form for every t); the Lean file; the Checks other than the computed ones of the filed §§4, 5, 10 and 12; the API bullets; the contracts and the consumers.

## Doubts about the filed text

- none

## Not verifiable

- The 58 needs-line citations of NoPatchRuleByDiagonalizationPartVII and what the routes take from them. That roadmap is a design on the board, neither on main nor an open pull request, and its text is not among the files of this pass. What the routes use (numbers below 16·#X and 8·#P in the recoding, at most 8·#records keys after trimming, the count (m + 2)^(n + #I), k(d) ≤ 4·size(d), at most (#records + 1)^K descriptors, at most 2^(2l·Σk) boundaries) agrees with what was filed for Part VII on the board, which I read.
- The planned NoPatchRuleByDiagonalizationPartIII §§2.4, 3.4 and 7.4: same reason.
- The sizes of the random samples in the Checks of 4.2, 4.3, 4.4 and 5.4, the 72 cases of the third sub-check of 10.1 (the least T with K·q^K + γ + 2(η + M) ≤ B(1) is 43, 43, 47 and 57 at the four parameter triples, recomputed) and the degrees 23, 47, 101 of the Check of 12.1 (they depend on the bracketing; each stays far below 1000, which is all the route uses).
- D/GrammarReset.lean, D/Clip.lean, D/GrammarExpand.lean, D/GrammarSocket.lean and the other files of the library named in the locators of Layers 0–8: only D/GrammarStep.lean was readable in this pass. The statements they support were recomputed from the README.
- Elaboration: no Lean was run in this pass.

## Source issues

- none

## For the human reviewers

- **Sequencing.** NoPatchRuleByDiagonalizationPartVII, cited 58 times on needs lines of README.md without the section sign, is a board design, not on main, an open pull request or in the merge order. The port needs it first.
- **Licence.** `Suggested.lean` restates declarations of github.com/openai/math (Apache-2.0; lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal/GrammarStep.lean): `Params.Plan` has the eleven conditions of Params.Plan in its order, `plan_eventually` the hypotheses of Params.plan.
- **Not tested.** OAI26lib carries all 44 locators; of its files only D/GrammarStep.lean could be read in this pass, so wording and arrangement were compared with that file alone (round 1 compared the other three).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "189dded26aaf6aec53d4f8636915fdc1d80976c7", "job": "RT-NoPatchRuleByDiagonalizationPartVIII~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
