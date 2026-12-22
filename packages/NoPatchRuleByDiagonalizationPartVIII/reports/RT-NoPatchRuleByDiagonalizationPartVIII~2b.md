<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43085#issuecomment-7971846628 -->
Red team round 2 pass b (claude) of 189dded

Verdict: accepted

**Source independence:** 13 passages compared with 1 source (OAI26lib, six files: the headers of D/GrammarReset.lean, D/Clip.lean, D/GrammarExpand.lean and D/GrammarStep.lean against the openings of Layers 2, 4, 5, 6 and 9; the docstrings of Well, Ready, overhead, Clip, GateOK, Params, Plan, Cost and Map.match_env against 1.1, 1.2, 1.3, 4.1, 5.2, 5.1, 10.1, the route of 12.1 and 0.1), none shared beyond four consecutive words; largest share OAI26lib, 44 of 44 locators; contents compared with OAI26lib (the headed parts of those four files): independent. Layer 1 joins the head and the tail of one file, Layers 5, 6 and 7 each join two parts, Layers 0 and 13 have no part of their own, and the order of Layers 4 to 13 is forced by the needs lines of 5.4, 6.1, 7.3, 8.1, 9.1, 10.1, 11.1, 12.1 and 13.1.

**Research link:** 13.1 is the step from the patch rule to compression in the diagonal argument of the OpenAI Math Release formal library (OpenAI, 2026), whose final statement no_patch serves that collection's statements on divisor classes of surfaces over finite fields and on Ш over function fields. Rests on the README Summary and OAI26lib (GrammarStep.lean, NoPatch.lean, read).

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math at commit 25d68c0, unrefereed Lean, read here: 13.1 is PatchImpliesCompression.stepFlavor). Field: mathematics, verified from the statements. The library's author is OpenAI, not the pull request's.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; one format note, not blocking. The first round raised no finding and twelve small corrections and format notes; all twelve are repaired at this head and no repair introduced an error. This pass found no false statement, no missing hypothesis and no departure from the filed text. This pass read, beyond what the first round could read, the design text of NoPatchRuleByDiagonalizationPartVII and the source files of Layers 1–8, and every use held. One matter is a human's: the supplier NoPatchRuleByDiagonalizationPartVII is still a board design (last section).

Source independence: 13 passages compared with 1 source (OAI26lib, six files: the headers of D/GrammarReset.lean, D/Clip.lean, D/GrammarExpand.lean and D/GrammarStep.lean against the openings of Layers 2, 4, 5, 6 and 9; the docstrings of Well, Ready, overhead, Clip, GateOK, Params, Plan, Cost and Map.match_env against 1.1, 1.2, 1.3, 4.1, 5.2, 5.1, 10.1, the route of 12.1 and 0.1), none shared beyond four consecutive words; largest share OAI26lib, 44 of 44 locators; contents compared with OAI26lib (the headed parts of those four files): independent. Layer 1 joins the head and the tail of one file, Layers 5, 6 and 7 each join two parts, Layers 0 and 13 have no part of their own, and the order of Layers 4 to 13 is forced by the needs lines of 5.4, 6.1, 7.3, 8.1, 9.1, 10.1, 11.1, 12.1 and 13.1.

Research link: 13.1 is the step from the patch rule to compression in the diagonal argument of the OpenAI Math Release formal library (OpenAI, 2026), whose final statement no_patch serves that collection's statements on divisor classes of surfaces over finite fields and on Ш over function fields. Rests on the README Summary and OAI26lib (GrammarStep.lean, NoPatch.lean, read).

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math at commit 25d68c0, unrefereed Lean, read here: 13.1 is PatchImpliesCompression.stepFlavor). Field: mathematics, verified from the statements. The library's author is OpenAI, not the pull request's.

## The first round's remarks, at this head

The first round had two passes, a and b, and no finding. Its small corrections and format notes, each checked against the text now:

| remark | state | the passage at this head |
| --- | --- | --- |
| a C01 = b C01 (the environment-socket theorem in the Lean file asks for nothing) | repaired | `Suggested.lean` has no `envSocket` and no `realises_envSocket_iff`; its module docstring lists six theorems; 0.1 keeps its statement, route, two Checks and locator, with no "Lean:" sentence; the "Formal statements" convention reads "… clipping 4.4 with its dyadic form 4.3 for real factors, and the plan at large scales 12.1 (the threshold that 13.1 consumes), each section naming its declaration …". `PortMap.env`, `PortMap.Passes` and `PortMap.Realises` remain and are used by `PanelCertificate`, `SeparatorScheme` and `Assembles`. |
| a C02 ("no statement here is unconditional in the classes") | repaired | "No statement here discharges a class: 13.1, 13.2 and the sections that say "given (PC)", "given (OL)" or "given (SR)" (Layer 2 says it in its setting) take the classes as hypotheses. No explicit value of T₀ is stated." True: Layers 1, 3–6, 8, 10 and 12 name no class. |
| a C03 = b N05 (the Check "Where the classes enter") | repaired | "(PC) in Layer 2 (2.1–2.3), 11.3 and 11.5; (OL) … in 7.1, 7.4, 9.2–9.4, 11.3 and 11.5; (SR) … in 9.1–9.4, 11.3 and 11.5; (CS) … in 13.1 and 13.2, which take all four." I reread each numbered section: the list is exact. |
| a C04 = b C02 ("planned" DivisorClassesOnSurfacesOverFiniteFields) | repaired | "the two statements of DivisorClassesOnSurfacesOverFiniteFields". That roadmap is an open roadmap and stands in the merge order before this one. |
| a C05 (the Numbering convention) | repaired | "The planned NoPatchRuleByDiagonalizationPartIX and NoPatchRuleByDiagonalizationPartX cite this part by paragraph and lettered clause. In such a citation, §N means Layer N and §N(x) its section N.m …". Checked on every layer against the filed text: §1(a)–(e) are 1.1–1.5, §2(a), (b) are 2.1, 2.2 and the unlettered conclusion is 2.3, and so on to §11(a)–(e); §12 and §13 are 12.1 and 13.1. |
| a N01 (the message bounds of 2.1) | repaired | New Check "The message bounds". Recomputed: at K = 1, w = 1 a well kit may have 4 records of heat 1 (record clause: 0 ≤ 2 at h = 0, 4 ≤ 4 at h = 1), 16·4 = 2^6 > 2^4; at K = 0, w = 4, 2^8 = 2^8; 2^(w+3) ≤ 2^(2w) exactly from w = 3. |
| a N02 (6.1 uses the monotonicity of smallness) | repaired | The needs line of 6.1 has NoPatchRuleByDiagonalization §3.2, and so have the Dependencies of Layer 6 and the contract entry. |
| b C03 (12.1 uses the separator constant) | repaired | The needs line of 12.1 has PlanarPricesInPositiveCharacteristic §2.2; the Dependencies say "(the separator constant of its Check)". The constant there, 1025^(32768a)·(8a + 1), gives 1025^(393216a)·(96a + 1) at shrink 12a, as the Check says. |
| b N01 (12.1 among the headlines) | repaired | "The plan at large scales is the threshold of the compression input: for a = 2^(p+1), if the expansion clause of the patch rule holds at all large widths, then for all z, t and σ the eleven conditions of the plan hold at every scale with T large." This is `plan_eventually` as typed. |
| b N02 (13.1 and 13.2 both stated) | no change asked | Both stay; 13.1 is the filed headline. |
| b N03 (1.5(iii) for decks) | repaired | "for kits with heat or decks U_i and U′_i", the filed wording; 9.3 and 1.5(iv) use it for the projection of a full kit onto its deck, which NoPatchRuleByDiagonalizationPartVII §4.1(a) gives. |
| b N04 (forward pointers in 1.1–1.3) | repaired in 1.2 | "Every rule of a ready deck is small at width 1000(K + 1)·2w, as (K + 1)·2w ≤ 1000(K + 1)·2w; when K is the cap of parameters (5.1), this width is bits(w) …". True: bits(w) = F·2w and F = 1000(K + 1). The bullets of 1.1 and 1.3 state facts with the place of their proof. |
| b N06 (the opening of Layer 6) | repaired | "This layer bounds the alternatives of a round: … every descriptor of a ready cut deck gets at most 2^(4w) alternatives …". It agrees with 6.3(i) and (ii) and shares no run of four words with the header of D/GrammarExpand.lean. |

No repair introduced an error: the sentences added (the Check of 2.1, the Summary sentence on 12.1, the two needs) were recomputed above and in the tables below.

## Findings

None.

## N01 — The convention "The calculus of records" lists the sections of NoPatchRuleByDiagonalizationPartVII that the roadmap uses and leaves out §§5.1 and 5.2

The transfer along equal multisets and the count of a socket (§§5.1 and 5.2 there) are used by 3.1 and stand in its needs line, in "Scope and ownership" and in the contracts; the list in the Conventions (line 23) stops at "13.1 and 13.2" without them. A reader who takes that list as the whole interface misses two sections. Adding "5.1, 5.2" there, with "transfer and socket counts" among the notions, closes it.

## Headline theorems and the Lean file

The README's headlines are the compression input (13.1, with its form for every t, 13.2), one round on a bundle (9.3 and 9.4), clipping (4.4, with 4.3), the reset (2.3), and the plan at large scales (12.1). `Suggested.lean` states 13.1, 13.2, 2.3, 4.4, 4.3 and 12.1; its module docstring names 9.3 and 9.4 as not statable and says what is missing (catalogs correct for a gate and their outputs, that is descriptors with layouts fixed by choice, windows and substitution, alternatives and the expanded deck with its zipper sockets). I agree that this is a construction of another roadmap and not a few simple definitions: NoPatchRuleByDiagonalizationPartVII needs its Layers 0, 5, 6, 9 and 12 for the expanded deck alone. No headline is forced through a stand-in. No declaration is padding by the one-tactic probe: every theorem needs the construction of its layer, and every definition is used by a stated theorem (`Params.buffer`, `Scale.area`, `Scale.width`, `dim`, `Params.cap`, `Params.quota` and `Params.depth` by `Params.Plan`; `ExpansionClause` by `Params.Plan` and `plan_eventually`). No `set_option`, no `lemma`, no sorry'd datum, no `True` placeholder; the seven imported modules exist at the pin.

## Declarations of `Suggested.lean` (90: 6 theorems, 71 definitions, 12 structures, 1 inductive type)

All in `namespace TauCetiRoadmap.NoPatchRuleByDiagonalizationPartVIII`, under `open Classical Filter`, in a `noncomputable section`. The elaborated types of all 90 were read beside the README; no declaration lost a binder (the only `variable` lines are the explicit `(s : Scale)`, `(G : PortMap V)`, `(U : Kit b Δ)`, `(L : Deck b Δ)`, `(Γ : CostGate Δ)`, `(S : Slab b)`, `(P : Params)` and `{R κ V}`; every instance a statement needs is a binder of its own).

| declarations | context | README | instances and values | result |
| --- | --- | --- | --- | --- |
| `Reading`, `Reading.weight`, `Reading.modulus` | none | Conventions; base §1.1 | weight(dyadic, −1) = 1/2; weight(modulo 2, −1) = 0, weight(modulo 2, 0) = 1; modulus 2 and m | same as the base roadmap's file, line for line |
| `Reading.Expands` | `[Fintype J]` | base §1.1 | modulo 3: 4 as ((0,1),(0,0)): e = 0, 4 ≡ 1 ✓; dyadic: 3/2 is not an integer, so only integer x expand | same |
| `Reading.Near`, `err` | none | base §1.2 | err(0) = 1, err(2) = 1/4; 3/2 near 0 at ε = 1/2 (z = 1), not at 1/4 | same |
| `Scale`, `Scale.B`, `Scale.N`, `Scale.D` | `(s : Scale)` | base §1.3 | B(0) = 1, B(1) = 2^T, N = 2^(B(10⁶)), D = N² | same; `Scale.L` of the base is unfolded into `N` |
| `PortMap`, `wedge`, `area`, `totalArea`, `PortMap.Connected`, `PortMap.IsFlow`, `PortMap.IsDisk` | `{V} (G)`, `[Fintype V]` for areas | base Layer 2 opening and §2.1 | one vertex, four stubs, list (v,0): stubs outside the list force u = 0 there, vertex sum forces u(v,0) = 0, both areas 0, a disk | same as the base file |
| `PortMap.LiftsOpenly` | `[Fintype V]` | base §2.1 | same vertex, list (v,0): the only list of sum 0 is (0); the zero flow lifts it | as the base README |
| `PortMap.IsPanel` | `[Fintype V] {b}` | base §2.1 | b = 1, one vertex: r 0 = v, stub at port 0, disk ✓; empty V with b ≥ 1: no r, not a panel; b = 0, empty V: a panel | as the base README |
| `PortMap.LimitedBy`, `PortMap.IsConnectedPartition`, `PortMap.SparseUpTo` | `[Fintype V]` for the first | PlanarPrices §2.2 | ports 0,1 and 2,3 paired: flows (x, −x, y, −y), area 0, limited by 0; partition of the path u–v–w into {u,w},{v}: no chain inside {u,w}, not connected; arcs counted as ordered pairs, bound 200(#s + k) | as cited; the library asks a finite index set, equivalent for finite V |
| `PortMap.IsCut` | `[Fintype V] {I}` | base §2.3 | nonempty V, K = 0: the block of v has 1 > 0 vertices, no cut; empty V: a cut; leader clause: keys 2,2,0 on names 0,1,2 fail | as the base README |
| `PortMap.env`, `PortMap.Passes` | `{Λ}` | PlanarPrices §2.2; 0.1 | ports 0,1 paired: env records (λ,1), (λ,0), (λ,2), (λ,3); empty V: every labelling passes | as cited |
| `IsRootMark`, `PanelCertificate` | none | Conventions; PlanarPrices §2.2(d) | M = 0: `name` into `Fin 0` forces no letter; `unique` vacuous (no panel on ≤ 0 vertices with b ≥ 1); `root` equals the library's "some vertex has terminal 0" clause by contraposition | the three clauses as cited |
| `SeparatorScheme` | none | Conventions; PlanarPrices §2.2(e) | (M, a, 0) with M ≥ 1: one vertex has a passing labelling and no cut of block size 0, so no scheme | as cited |
| `OpenLiftClass`, `SparseMinorClass`, `PanelCertClass`, `SeparatorClass` | none | base §4.1 | (PC) asks b ≥ 1; (CS) gives K ≥ 1 and σ for every shrink, all M | the four library classes, read in D/DiskSpec.lean and D/SeparatorSpec.lean |
| `LocalRule`, `LocalRule.Small`, `PortMap.partitionFunction`, `Piece`, `Piece.value`, `PatchRule` | none | base §3.2 | rule with 2 states, messages (1,1): small at 1, not at 0; s = 0 excluded; `Piece` with s ≥ 1 has a vertex (a leg lives on it) | same as the base file |
| `sockets`, `Balanced`, `PortMap.Realises` | `{R κ V}` | base §3.3 | sockets (a,b),(b,a),(c,c),(d,d): balanced, one realisation | same as the base file |
| `Assembles`, `IsConfiguration` | `{b} {R κ : Type}` | base §§3.3, 3.4 | b = 0: no root mark, no configuration; "at most one root" is the pairwise clause | as the base README |
| `Kit`, `Kit.Assembles`, `Kit.IsConfig`, `Kit.cost`, `Kit.weightOf` | `{b} {Δ : Type} (U)` | base §§3.3, 3.4 | empty multiset: cost 0, weight 1, not a configuration (no root) | as cited; the heat is carried and forgotten by compressions |
| `Kit.Refines` | same | PartVII §3.1 | identity: a refinement; keeps heat, so the full kit of the reset deck must carry the heats of U, which 2.1 arranges through the profile | π_* bijective at every x, as cited |
| `Deck`, `Deck.Assembles`, `Deck.IsStructConfig`, `Deck.fullKit` | `{b} {Δ} (L)` | base §3.3 | socket ((k,h),(k′,h′)): reverse is ((k′,h′),(k,h)); the Check of 1.5 (message (0,1) at a stub) has no configuration | as cited |
| `CutDeck` | none | PartVII §9.1 | `peer_fst` and the guarantee on realised structural configurations | as cited |
| `CostGate`, `CostGate.Accepts`, `CostGate.coeff`, `bundleValue` | `{Δ} (Γ)`; `[Fintype I]` | base §3.4 | Γ₀ (slope 1, limit 0): accepts (j,0) iff j ≤ 0; no kit: the value is coeff(j, 0) | as cited |
| `Slab`, `Slab.value`, `Slab.Within` | `{b} (S)` | base §3.4 | one vertex, states of weights 1, −1 and bits 0, 1, messages (0,0): value 1 at x = 0, −1 at x = 1; message (0,1) at a stub: 0 | as cited |
| `HasCompression`, `CompressionProperty` | none | base §3.4 | A empty: only the empty family, the gate must accept (0,0); t = 0 allowed in `HasCompression`, `CompressionProperty` asks t ≥ 100 | field by field the library's Compression and HasCompression (D/GrammarSpec.lean) |
| `Kit.Well`, `CutDeck.Ready`, `overhead` | explicit binders | 1.1, 1.2, 1.3 | heats 0,1,1,1 at w = 1 ✓; K = 0: vocabulary clause 1 ≤ 2^w; overhead(1,0,0,0,0) = 2^5018 + 2; overhead(0,…) = 1 | the library's Well, Ready and overhead (D/GrammarReset.lean), term by term |
| `reset` | `[Fintype Δ]`, all hypotheses explicit | 2.3 | K = 0: no scheme for (A, ρ, 0) with A ≥ b ≥ 1, vacuous; ρ = 0: the last clause of a cut is empty, allowed; K = 1, w = 1: the message bound 16·4 = 2^6 exceeds 2^4, excluded by 4 ≤ w; K = 0, w = 4: 2^8 = 2^8 | README statement; the library's reset with the kit's built-in b ≥ 1 and assembly made explicit |
| `Clip` | `{I} [Fintype I]` | 4.1 | I empty: −LwN ≤ d ≤ 0; N = B = L = w = 1, d = 0, e = −5: holds | the library's Clip |
| `clip_dyadic` | explicit | 4.3 | N = 0: I empty, d = 0 exact, d < 0: 2^d ≤ 1 = err(0); C = 0: err(0) = 1, trivial modulo 2; B = C = 2, L = 2, x = 3/2: hypothesis 8B(C+2) ≤ L fails and so does the conclusion | README statement; the library's clip_prod |
| `clip_expands` | explicit | 4.4 | modulo 3, x = (4, 5), d = 0: 20 − 2 = 18 ≡ 0; d = −1: both sides 0 | README statement; the library's expands_prod |
| `Params`, `Params.q`, `Params.beta`, `Params.gamma`, `Params.F`, `Params.C`, `Params.lam`, `Params.eta`, `Params.depth` | `(P : Params)` | 5.1 | (2,1,0): 16, 1536, 3072, 2000, 28004, 688275456, 4228764401664; (1,1,0): 8, 384, 768 | the library's Params, q, damage, B, F, C, L, H, depth |
| `ExpansionClause` | none | 6.2 | the body of `PatchRule` under its `∀ᶠ w`, with (L, H, w) renamed | `PatchRule φ` unfolds to ∀ K ∃ M > 0 ∀ L H > 2M, ∀ᶠ w, `ExpansionClause φ K M L H w` |
| `Params.buffer` | explicit `(P)` | Layer 7 opening, 7.3 | (2,1,0), w = 1: 16 + 3072 + 2η | the library's buffer |
| `Scale.area`, `Scale.width`, `dim`, `Params.cap`, `Params.quota` | explicit | 10.1 | width(T) = B(t+13); quota(T) = N·B(z)·B(1) (T − T = 0); quota(r) for r > T is quota(T) (truncated subtraction, as the README's ∸) | the library's area, width, dim, cap, quota |
| `Params.Plan` | explicit | 10.1 | eleven conjuncts in the README's order; (8) is `ExpansionClause … (2 * W)` for W ≥ B(t+1) | the library's Plan, field by field |
| `plan_eventually` | explicit | 12.1 | quantifiers: a, K, M, p fixed, then ∀ z t σ ∃ T₀ ∀ scales; hypothesis at widths W, conclusion uses 2W ≥ W | README statement; the library's Params.plan (OAI26lib line 680) |
| `compression_input` | explicit | 13.1 | four classes and `PatchRule φ` as hypotheses; no instance arguments hidden | README statement |
| `compression_every_t` | explicit | 13.2 | t = 0: slabs within width B(0) = 1; `compression_input` is its case t ≥ 100 | README statement; the library's term discards t ≥ 100 (OAI26lib line 712) |

## Targets of the README (44 sections) — the adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.1 environment sockets, "iff" | one vertex, ports 0,1 paired; keys without ports | sockets ((λ,0),(λ,1)), ((λ,1),(λ,0)), ((λ,2),(λ,2)), ((λ,3),(λ,3)), distinct; without ports (λ,λ) four times and the pairing map realises the four-stub environment | both directions hold; the ports are needed | none |
| 1.1 well | heats 0,1,1,1, w = 1 | 1 ≤ 2, 4 ≤ 4, 4 > 2^w | Check true | none |
| 1.2 ready | K = 0; K = 1 | 1 ≤ 2^w; #records ≤ 2^w − 2 | true | none |
| 1.3 overhead | (1,0,0,0,0); K = 0 | ℓ = 2^1002, 2^5018 + 2; 1 | true; monotone factor by factor | none |
| 1.4 budget | I empty; q = 0 | budgeted iff Γ rejects (j,0) or P(j); mass_0 of a record of heat 1 is 0 | true | none |
| 1.5(i)–(vi) | N = 0; K = 1; the deck of the Check of (iv) | 1 tuple = 2^0; (2^w)^(N + #I) ≤ 2^(2wN); keys ≤ 2^((K+1)w+3); the record with sockets (i,i) realises on four stubs, is a panel, and its full-kit socket ((2,0),(2,1)) has no reverse | true; (iv) needs the nonzero weight | none |
| 2.1 messages | K = 1, w = 1; K = 0, w = 4; heat 0 at w = 3 | 2^6 > 2^4; 2^8 = 2^8; 2^6 = 2^6 | true from w ≥ 4 | none |
| 2.2(i)–(v) | two copies of the root tile on two stub vertices; V empty | realised, disconnected, names equal; the empty map is no panel for b ≥ 1 | hypotheses needed and present; labels ≤ (b+1)·2(K+1)(2Z+1)^#Δ(A+b+2)^1000(A+2)^σ ≤ ℓ as b ≤ A; tiles ≤ ℓ(4ℓ)^4 | none |
| 2.3 reset | K = 0; ρ = 0 | vacuous (no scheme); allowed | true | none |
| 3.1 slab kit | one vertex, two states; message (0,1) at a stub | S(0) = 1, S(1) = −1; S(1) = 0 | true; A·2^u ≤ 2^w gives the record clause at every h | none |
| 3.2 initial gate | j = 1; I empty; q = 0 | Γ₀ rejects (1,0), 0 ≠ 2·Π S; both sides ω_φ(j); masses of heat 0 are 1 for every q | true for j ≤ 0 | none |
| 4.1, 4.2 | I = {1}, N = B = L = w = 1, d = 0, e = −5 | Clip holds, d + e = −5 < −2 | hypothesis e ≥ −Lw needed and present; the tail: 2BLw·# ≤ −d + LwN ≤ 2LwN | none |
| 4.3 | d < −LwN; B = 2, C = 2, L = 2; N = 0 | 2^(d+CwN) ≤ 2^(−CwN) as L ≥ 2C; group bound N(Cw+1) − 2N(C+2)w = −CwN − 4wN + N ≤ −CwN − N; 3/2 at distance 1/2 > 1/4 from 2ℤ | true; the window hypothesis is needed | none |
| 4.4 | modulo 3 at d = 0, −1; d = 0 with every e = 0 | Clip(…; 0, 0) holds as Lw ≥ 16; 18 ≡ 0; both weights 0 | true | none |
| 5.1 | (2,1,0), (1,1,0) | as in the table above; 2M < λ ≤ η | true | none |
| 5.2 | Γ₀; slope +1 at τ | exponent j + c(τ) ≤ 0 | true | none |
| 5.3, 5.4 | Δ = {τ}, c(τ) = −3, m = 2, e = −1, w = 1, N = 5, j = 1; w = 0, N = 1; N = 0 | tariff (−3; 2, 3, 0, −4); accepted (−2 ≤ 0, 2 ≤ 5, 2 ≤ 10λ, 0 ≤ 5, −3 ≤ 0); exponent −3; limit 1 at vol > S = 0 | (i)–(iii) true; w ≥ 1 needed in (iii) | none |
| 6.1, 6.2 | W ≥ 1, modulo m | (−λ′ + M)W < 0 < η′W | true | none |
| 6.3 | h = 0 and h ≥ 1; five cold records, one port, a = 1 | q·q^(h∸1) ≤ q^h + q; 20 > 17; fresh: 3k ≤ 12·size, 4a·3k = ρk, 4a·12K·q^K = β; −λw < e gives (−λ + M)·2w < e as λ > 2M | true; the two cases are exhaustive | none |
| 6.4 | — | the alternatives of 6.3 with the tariffs | true | none |
| 7.1–7.5 | h = 0; K = 1 | 6 + 2000 ≤ 4096; tariff entries ≤ KZ, K·q^K, γ, KZ + (η + M)·2w ≤ (K + 2)Z; 12KF·2w ≤ C·2w | true | none |
| 8.1 | (2,1,0) | 2F + 4 = 4004 ≤ C = 28004; k + l ≤ n of base §1.2(b)(ii) with k = 2F·2wN, l = 4·2wN, n = C·2wN | true | none |
| 8.2 | — | 4aΣm′ ≤ 3N + β(N/γ + N/γ) = 4N; high_w is the tail of 4.2 at B = γ, L = λ, width 2w | true | none |
| 9.1 | — | boundary data ≤ 2^(2·bits(w)·Σk), Σk ≤ volume/ρ | true, given PartVII §§11.2(c), 11.3(a), 11.4, 13.1, 13.2 as read | none |
| 9.2, 9.3 | a = 1 | N ≤ N′: no progress | true | none |
| 9.4 | I empty; w = 1 | κ_Γ(j,0) against κ_Γ⁺(j,0): differ only for j < −λ·2w·N, by 2^j < 2^(−2N); 2wN + 2N ≤ 8wN | true | none |
| 10.1 | K = 1, t = 0, T = 8, 9 | 412.7 > 256; 464.3 ≤ 512; width(T) = B(t+13); depth = 4λ·N·B(p+z+t+15); 3·3·6·4·3·8 = 5184 toy values | true | none |
| 10.2 | r = T; r > T | quota(T) = N·B(z)·B(1); statements for r ≤ T only where needed | true | none |
| 11.1–11.5 | r = 0; r + 1 | #Δ = 1 = dim(0); #Δ + 4 ≤ dim(r+1); err(q) + err(2q) ≤ err(q/a) for q ≥ 2, a ≥ 2; b_x ≤ B(p) ≤ area(r) | true | none |
| 12.1 | the degree rules | area, cap 5; factors of ℓ 23 and 23; ℓ 47; overhead 101; the quantity of (6) 15 (as 4·λ·B·a^T·B·B, left to right); K = 1025^786432·193, log K = 7865435.04, about 2.37·10^6 digits | true; T₀ exists and exceeds K | none |
| 13.1, 13.2 | t = 0; t ≥ 100 | λ > 2M and η ≥ λ > 2M give E at all large W; 13.1 is 13.2 at t ≥ 100 | true, given the classes | none |

## Supplier citations of the needs lines

Every needs line was read. NoPatchRuleByDiagonalization, PlanarPricesInPositiveCharacteristic and NoPatchRuleByDiagonalizationPartII were read at their open heads; NoPatchRuleByDiagonalizationPartVII is a design on the board, read at its head 795e3b0, where all 27 cited sections exist and state what is used (the last section says what follows from its status). The needs line of each section and the sentence of its layer's Dependencies paragraph name the same items in all 44 sections.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | NoPatchRuleByDiagonalization §3.3 | open head 665c444 | yes | sockets, realisation, (a)(ii) uniqueness, kits with heat, decks, full kits |
| 0.1 | PlanarPricesInPositiveCharacteristic §2.2 | open head 031ad26 | yes | environments and tests; (d) panel certificates; (e) separator schemes with K = 1025^(32768a)·(8a + 1) |
| 1.1 | NoPatchRuleByDiagonalization §3.3 | open head 665c444 | yes | sockets, realisation, (a)(ii) uniqueness, kits with heat, decks, full kits |
| 1.1 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations, costs, gates, κ_φ, bundle values, slabs, compressions, CP_φ |
| 1.2 | NoPatchRuleByDiagonalization §3.2 | open head 665c444 | yes | local rules, smallness (monotone in the width), partition functions, pieces, PR_φ |
| 1.2 | NoPatchRuleByDiagonalizationPartVII §9.1 | board design 795e3b0 (not a roadmap the checks read) | yes | cut decks with rate and cap, peer of the first key, the guarantee |
| 1.4 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations, costs, gates, κ_φ, bundle values, slabs, compressions, CP_φ |
| 1.4 | NoPatchRuleByDiagonalizationPartVII §1.1 | board design 795e3b0 (not a roadmap the checks read) | yes | unweighted kits, structural configurations, μ_q; a realising map of a configuration is a panel |
| 1.5 | NoPatchRuleByDiagonalization §3.3 | open head 665c444 | yes | sockets, realisation, (a)(ii) uniqueness, kits with heat, decks, full kits |
| 1.5 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations, costs, gates, κ_φ, bundle values, slabs, compressions, CP_φ |
| 1.5 | NoPatchRuleByDiagonalizationPartVII §2.1 | board design 795e3b0 (not a roadmap the checks read) | yes | projections of unweighted kits |
| 1.5 | NoPatchRuleByDiagonalizationPartVII §2.2 | board design 795e3b0 (not a roadmap the checks read) | yes | (b) costs and masses kept; (c) configurations to configurations |
| 1.5 | NoPatchRuleByDiagonalizationPartVII §3.3 | board design 795e3b0 (not a roadmap the checks read) | yes | trimmed kit: at most 8·#records keys, refines by the identity |
| 1.5 | NoPatchRuleByDiagonalizationPartVII §4.1 | board design 795e3b0 (not a roadmap the checks read) | yes | (a) forgetting the state is a projection |
| 1.5 | NoPatchRuleByDiagonalizationPartVII §4.2 | board design 795e3b0 (not a roadmap the checks read) | yes | (a) nonzero aggregate weight gives a configuration over c |
| 1.5 | NoPatchRuleByDiagonalizationPartVII §8.1 | board design 795e3b0 (not a roadmap the checks read) | yes | (d) #m ≤ μ_q(m) for q ≥ 1; observations |
| 1.5 | NoPatchRuleByDiagonalizationPartVII §8.2 | board design 795e3b0 (not a roadmap the checks read) | yes | (iii) #Y ≤ (m + 2)^(n + #I) |
| 2.1 | NoPatchRuleByDiagonalization §3.2 | open head 665c444 | yes | local rules, smallness (monotone in the width), partition functions, pieces, PR_φ |
| 2.1 | NoPatchRuleByDiagonalization §3.3 | open head 665c444 | yes | sockets, realisation, (a)(ii) uniqueness, kits with heat, decks, full kits |
| 2.1 | NoPatchRuleByDiagonalization §4.1 | open head 665c444 | yes | (OL), (SR), (PC), (CS) as named statements |
| 2.1 | NoPatchRuleByDiagonalizationPartVII §3.2 | board design 795e3b0 (not a roadmap the checks read) | yes | (a) same matching pattern, same realisations; (c) keys below 16·#X, below 8·#{P} on P |
| 2.1 | NoPatchRuleByDiagonalizationPartVII §9.1 | board design 795e3b0 (not a roadmap the checks read) | yes | cut decks with rate and cap, peer of the first key, the guarantee |
| 2.1 | PlanarPricesInPositiveCharacteristic §2.2 | open head 031ad26 | yes | environments and tests; (d) panel certificates; (e) separator schemes with K = 1025^(32768a)·(8a + 1) |
| 2.2 | NoPatchRuleByDiagonalization §2.1 | open head 665c444 | yes | flows, disks, open lifts along a list; panels with b terminals |
| 2.2 | NoPatchRuleByDiagonalization §2.3 | open head 665c444 | yes | cuts of shrink a and block size K for names, K = 0 allowed |
| 2.2 | NoPatchRuleByDiagonalization §3.3 | open head 665c444 | yes | sockets, realisation, (a)(ii) uniqueness, kits with heat, decks, full kits |
| 2.2 | NoPatchRuleByDiagonalizationPartVII §1.1 | board design 795e3b0 (not a roadmap the checks read) | yes | unweighted kits, structural configurations, μ_q; a realising map of a configuration is a panel |
| 2.2 | NoPatchRuleByDiagonalizationPartVII §2.1 | board design 795e3b0 (not a roadmap the checks read) | yes | projections of unweighted kits |
| 2.2 | NoPatchRuleByDiagonalizationPartVII §2.4 | board design 795e3b0 (not a roadmap the checks read) | yes | unique-lift criterion for bijectivity at x |
| 2.2 | NoPatchRuleByDiagonalizationPartVII §3.1 | board design 795e3b0 (not a roadmap the checks read) | yes | refinements; (b) equal bundle values |
| 2.2 | NoPatchRuleByDiagonalizationPartVII §3.2 | board design 795e3b0 (not a roadmap the checks read) | yes | (a) same matching pattern, same realisations; (c) keys below 16·#X, below 8·#{P} on P |
| 2.2 | NoPatchRuleByDiagonalizationPartVII §9.1 | board design 795e3b0 (not a roadmap the checks read) | yes | cut decks with rate and cap, peer of the first key, the guarantee |
| 2.2 | PlanarPricesInPositiveCharacteristic §2.2 | open head 031ad26 | yes | environments and tests; (d) panel certificates; (e) separator schemes with K = 1025^(32768a)·(8a + 1) |
| 2.3 | NoPatchRuleByDiagonalization §4.1 | open head 665c444 | yes | (OL), (SR), (PC), (CS) as named statements |
| 3.1 | NoPatchRuleByDiagonalization §2.1 | open head 665c444 | yes | flows, disks, open lifts along a list; panels with b terminals |
| 3.1 | NoPatchRuleByDiagonalization §3.2 | open head 665c444 | yes | local rules, smallness (monotone in the width), partition functions, pieces, PR_φ |
| 3.1 | NoPatchRuleByDiagonalization §3.3 | open head 665c444 | yes | sockets, realisation, (a)(ii) uniqueness, kits with heat, decks, full kits |
| 3.1 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations, costs, gates, κ_φ, bundle values, slabs, compressions, CP_φ |
| 3.1 | NoPatchRuleByDiagonalizationPartVII §1.1 | board design 795e3b0 (not a roadmap the checks read) | yes | unweighted kits, structural configurations, μ_q; a realising map of a configuration is a panel |
| 3.1 | NoPatchRuleByDiagonalizationPartVII §5.1 | board design 795e3b0 (not a roadmap the checks read) | yes | transfer of distinct sockets and panel along equal multisets |
| 3.1 | NoPatchRuleByDiagonalizationPartVII §5.2 | board design 795e3b0 (not a roadmap the checks read) | yes | multiplicity of a record read off a socket only it carries |
| 3.2 | NoPatchRuleByDiagonalization §1.1 | open head 665c444 | yes | readings, ω_φ, μ_φ, expansion in both readings |
| 3.2 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations, costs, gates, κ_φ, bundle values, slabs, compressions, CP_φ |
| 4.3 | NoPatchRuleByDiagonalization §1.2 | open head 665c444 | yes | nearness; (b)(i) sum of errors, (ii) 2^k terms with k + l ≤ n, (iii) err(c) for c < a, b |
| 4.4 | NoPatchRuleByDiagonalization §1.1 | open head 665c444 | yes | readings, ω_φ, μ_φ, expansion in both readings |
| 4.4 | NoPatchRuleByDiagonalization §1.2 | open head 665c444 | yes | nearness; (b)(i) sum of errors, (ii) 2^k terms with k + l ≤ n, (iii) err(c) for c < a, b |
| 5.2 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations, costs, gates, κ_φ, bundle values, slabs, compressions, CP_φ |
| 5.3 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations, costs, gates, κ_φ, bundle values, slabs, compressions, CP_φ |
| 5.4 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations, costs, gates, κ_φ, bundle values, slabs, compressions, CP_φ |
| 6.1 | NoPatchRuleByDiagonalization §3.2 | open head 665c444 | yes | local rules, smallness (monotone in the width), partition functions, pieces, PR_φ |
| 6.1 | NoPatchRuleByDiagonalizationPartVII §9.2 | board design 795e3b0 (not a roadmap the checks read) | yes | layouts and descriptors; open lift along the ports; k ≥ 1 without terminal |
| 6.1 | NoPatchRuleByDiagonalizationPartVII §12.1 | board design 795e3b0 (not a roadmap the checks read) | yes | alternatives (substituting window, observations, heats, rules, exponent), catalogs |
| 6.2 | NoPatchRuleByDiagonalization §1.1 | open head 665c444 | yes | readings, ω_φ, μ_φ, expansion in both readings |
| 6.2 | NoPatchRuleByDiagonalization §3.2 | open head 665c444 | yes | local rules, smallness (monotone in the width), partition functions, pieces, PR_φ |
| 6.3 | NoPatchRuleByDiagonalization §1.1 | open head 665c444 | yes | readings, ω_φ, μ_φ, expansion in both readings |
| 6.3 | NoPatchRuleByDiagonalization §3.2 | open head 665c444 | yes | local rules, smallness (monotone in the width), partition functions, pieces, PR_φ |
| 6.3 | NoPatchRuleByDiagonalizationPartII §3.3 | open head 43e69c7 | yes | windows with ports; W′ substitutes for W when neither has a terminal, OpenLift(W, s) and Disk(W′, s′) |
| 6.3 | NoPatchRuleByDiagonalizationPartVII §8.1 | board design 795e3b0 (not a roadmap the checks read) | yes | (d) #m ≤ μ_q(m) for q ≥ 1; observations |
| 6.3 | NoPatchRuleByDiagonalizationPartVII §9.2 | board design 795e3b0 (not a roadmap the checks read) | yes | layouts and descriptors; open lift along the ports; k ≥ 1 without terminal |
| 6.3 | NoPatchRuleByDiagonalizationPartVII §9.3 | board design 795e3b0 (not a roadmap the checks read) | yes | 1 ≤ size ≤ K, k ≤ 4·size, at most (#records + 1)^K descriptors |
| 6.3 | NoPatchRuleByDiagonalizationPartVII §11.4 | board design 795e3b0 (not a roadmap the checks read) | yes | value of a descriptor; factorised weight when rules are small at l |
| 6.3 | NoPatchRuleByDiagonalizationPartVII §12.1 | board design 795e3b0 (not a roadmap the checks read) | yes | alternatives (substituting window, observations, heats, rules, exponent), catalogs |
| 6.4 | NoPatchRuleByDiagonalizationPartVII §12.1 | board design 795e3b0 (not a roadmap the checks read) | yes | alternatives (substituting window, observations, heats, rules, exponent), catalogs |
| 7.1 | NoPatchRuleByDiagonalization §4.1 | open head 665c444 | yes | (OL), (SR), (PC), (CS) as named statements |
| 7.1 | NoPatchRuleByDiagonalizationPartVII §11.1 | board design 795e3b0 (not a roadmap the checks read) | yes | (a) exhibits exist given (OL) |
| 7.1 | NoPatchRuleByDiagonalizationPartVII §11.2 | board design 795e3b0 (not a roadmap the checks read) | yes | (c) sums of sizes, terminal records, masses and costs over an exhibit |
| 7.1 | NoPatchRuleByDiagonalizationPartVII §12.3 | board design 795e3b0 (not a roadmap the checks read) | yes | expanded deck is a deck; u↓ is a structural configuration |
| 7.1 | NoPatchRuleByDiagonalizationPartVII §13.1 | board design 795e3b0 (not a roadmap the checks read) | yes | choices in bijection with the configurations over c |
| 7.1 | NoPatchRuleByDiagonalizationPartVII §13.2 | board design 795e3b0 (not a roadmap the checks read) | yes | size, mass, cost and factorised weight of an expansion |
| 7.2 | NoPatchRuleByDiagonalizationPartVII §9.3 | board design 795e3b0 (not a roadmap the checks read) | yes | 1 ≤ size ≤ K, k ≤ 4·size, at most (#records + 1)^K descriptors |
| 7.2 | NoPatchRuleByDiagonalizationPartVII §12.2 | board design 795e3b0 (not a roadmap the checks read) | yes | expanded deck: records (tag, vertex), charge at one vertex |
| 7.3 | NoPatchRuleByDiagonalizationPartVII §9.3 | board design 795e3b0 (not a roadmap the checks read) | yes | 1 ≤ size ≤ K, k ≤ 4·size, at most (#records + 1)^K descriptors |
| 7.4 | NoPatchRuleByDiagonalization §4.1 | open head 665c444 | yes | (OL), (SR), (PC), (CS) as named statements |
| 7.4 | NoPatchRuleByDiagonalizationPartVII §4.1 | board design 795e3b0 (not a roadmap the checks read) | yes | (a) forgetting the state is a projection |
| 7.4 | NoPatchRuleByDiagonalizationPartVII §12.2 | board design 795e3b0 (not a roadmap the checks read) | yes | expanded deck: records (tag, vertex), charge at one vertex |
| 7.5 | NoPatchRuleByDiagonalization §3.2 | open head 665c444 | yes | local rules, smallness (monotone in the width), partition functions, pieces, PR_φ |
| 7.5 | NoPatchRuleByDiagonalizationPartVII §9.3 | board design 795e3b0 (not a roadmap the checks read) | yes | 1 ≤ size ≤ K, k ≤ 4·size, at most (#records + 1)^K descriptors |
| 7.5 | NoPatchRuleByDiagonalizationPartVII §11.4 | board design 795e3b0 (not a roadmap the checks read) | yes | value of a descriptor; factorised weight when rules are small at l |
| 7.5 | NoPatchRuleByDiagonalizationPartVII §12.1 | board design 795e3b0 (not a roadmap the checks read) | yes | alternatives (substituting window, observations, heats, rules, exponent), catalogs |
| 8.1 | NoPatchRuleByDiagonalization §1.2 | open head 665c444 | yes | nearness; (b)(i) sum of errors, (ii) 2^k terms with k + l ≤ n, (iii) err(c) for c < a, b |
| 8.1 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations, costs, gates, κ_φ, bundle values, slabs, compressions, CP_φ |
| 9.1 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations, costs, gates, κ_φ, bundle values, slabs, compressions, CP_φ |
| 9.1 | NoPatchRuleByDiagonalization §4.1 | open head 665c444 | yes | (OL), (SR), (PC), (CS) as named statements |
| 9.1 | NoPatchRuleByDiagonalizationPartVII §7.1 | board design 795e3b0 (not a roadmap the checks read) | yes | boundaries of width l, at most 2^(2l·Σk) |
| 9.1 | NoPatchRuleByDiagonalizationPartVII §11.2 | board design 795e3b0 (not a roadmap the checks read) | yes | (c) sums of sizes, terminal records, masses and costs over an exhibit |
| 9.1 | NoPatchRuleByDiagonalizationPartVII §11.3 | board design 795e3b0 (not a roadmap the checks read) | yes | (a) given (SR), rate·Σk ≤ #c |
| 9.1 | NoPatchRuleByDiagonalizationPartVII §11.4 | board design 795e3b0 (not a roadmap the checks read) | yes | value of a descriptor; factorised weight when rules are small at l |
| 9.1 | NoPatchRuleByDiagonalizationPartVII §13.1 | board design 795e3b0 (not a roadmap the checks read) | yes | choices in bijection with the configurations over c |
| 9.1 | NoPatchRuleByDiagonalizationPartVII §13.2 | board design 795e3b0 (not a roadmap the checks read) | yes | size, mass, cost and factorised weight of an expansion |
| 9.2 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations, costs, gates, κ_φ, bundle values, slabs, compressions, CP_φ |
| 9.2 | NoPatchRuleByDiagonalization §4.1 | open head 665c444 | yes | (OL), (SR), (PC), (CS) as named statements |
| 9.2 | NoPatchRuleByDiagonalizationPartVII §11.1 | board design 795e3b0 (not a roadmap the checks read) | yes | (a) exhibits exist given (OL) |
| 9.2 | NoPatchRuleByDiagonalizationPartVII §11.2 | board design 795e3b0 (not a roadmap the checks read) | yes | (c) sums of sizes, terminal records, masses and costs over an exhibit |
| 9.2 | NoPatchRuleByDiagonalizationPartVII §11.3 | board design 795e3b0 (not a roadmap the checks read) | yes | (a) given (SR), rate·Σk ≤ #c |
| 9.2 | NoPatchRuleByDiagonalizationPartVII §13.1 | board design 795e3b0 (not a roadmap the checks read) | yes | choices in bijection with the configurations over c |
| 9.2 | NoPatchRuleByDiagonalizationPartVII §13.2 | board design 795e3b0 (not a roadmap the checks read) | yes | size, mass, cost and factorised weight of an expansion |
| 9.3 | NoPatchRuleByDiagonalization §4.1 | open head 665c444 | yes | (OL), (SR), (PC), (CS) as named statements |
| 9.3 | NoPatchRuleByDiagonalizationPartVII §4.1 | board design 795e3b0 (not a roadmap the checks read) | yes | (a) forgetting the state is a projection |
| 9.4 | NoPatchRuleByDiagonalization §1.2 | open head 665c444 | yes | nearness; (b)(i) sum of errors, (ii) 2^k terms with k + l ≤ n, (iii) err(c) for c < a, b |
| 9.4 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations, costs, gates, κ_φ, bundle values, slabs, compressions, CP_φ |
| 9.4 | NoPatchRuleByDiagonalization §4.1 | open head 665c444 | yes | (OL), (SR), (PC), (CS) as named statements |
| 9.4 | NoPatchRuleByDiagonalizationPartVII §4.3 | board design 795e3b0 (not a roadmap the checks read) | yes | (b) bundle value of full kits as a sum over structural configurations |
| 9.4 | NoPatchRuleByDiagonalizationPartVII §13.1 | board design 795e3b0 (not a roadmap the checks read) | yes | choices in bijection with the configurations over c |
| 10.1 | NoPatchRuleByDiagonalization §1.3 | open head 665c444 | yes | scales: 10^5000 ≤ f < T, T^f < 2^T, B(i), N, D = N² |
| 10.2 | NoPatchRuleByDiagonalization §1.3 | open head 665c444 | yes | scales: 10^5000 ≤ f < T, T^f < 2^T, B(i), N, D = N² |
| 11.1 | NoPatchRuleByDiagonalization §1.2 | open head 665c444 | yes | nearness; (b)(i) sum of errors, (ii) 2^k terms with k + l ≤ n, (iii) err(c) for c < a, b |
| 11.1 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations, costs, gates, κ_φ, bundle values, slabs, compressions, CP_φ |
| 11.3 | NoPatchRuleByDiagonalization §1.2 | open head 665c444 | yes | nearness; (b)(i) sum of errors, (ii) 2^k terms with k + l ≤ n, (iii) err(c) for c < a, b |
| 11.3 | NoPatchRuleByDiagonalization §4.1 | open head 665c444 | yes | (OL), (SR), (PC), (CS) as named statements |
| 11.3 | NoPatchRuleByDiagonalizationPartVII §3.1 | board design 795e3b0 (not a roadmap the checks read) | yes | refinements; (b) equal bundle values |
| 11.4 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations, costs, gates, κ_φ, bundle values, slabs, compressions, CP_φ |
| 11.4 | NoPatchRuleByDiagonalizationPartVII §3.1 | board design 795e3b0 (not a roadmap the checks read) | yes | refinements; (b) equal bundle values |
| 11.4 | NoPatchRuleByDiagonalizationPartVII §3.3 | board design 795e3b0 (not a roadmap the checks read) | yes | trimmed kit: at most 8·#records keys, refines by the identity |
| 11.5 | NoPatchRuleByDiagonalization §2.1 | open head 665c444 | yes | flows, disks, open lifts along a list; panels with b terminals |
| 11.5 | NoPatchRuleByDiagonalization §4.1 | open head 665c444 | yes | (OL), (SR), (PC), (CS) as named statements |
| 12.1 | NoPatchRuleByDiagonalization §1.3 | open head 665c444 | yes | scales: 10^5000 ≤ f < T, T^f < 2^T, B(i), N, D = N² |
| 12.1 | PlanarPricesInPositiveCharacteristic §2.2 | open head 031ad26 | yes | environments and tests; (d) panel certificates; (e) separator schemes with K = 1025^(32768a)·(8a + 1) |
| 13.1 | NoPatchRuleByDiagonalization §3.2 | open head 665c444 | yes | local rules, smallness (monotone in the width), partition functions, pieces, PR_φ |
| 13.1 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations, costs, gates, κ_φ, bundle values, slabs, compressions, CP_φ |
| 13.1 | NoPatchRuleByDiagonalization §4.1 | open head 665c444 | yes | (OL), (SR), (PC), (CS) as named statements |
| 13.1 | NoPatchRuleByDiagonalization §4.3 | open head 665c444 | yes | (I2_φ): given the four classes, PR_φ implies CP_φ |
| 13.2 | NoPatchRuleByDiagonalization §3.2 | open head 665c444 | yes | local rules, smallness (monotone in the width), partition functions, pieces, PR_φ |
| 13.2 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations, costs, gates, κ_φ, bundle values, slabs, compressions, CP_φ |
| 13.2 | NoPatchRuleByDiagonalization §4.1 | open head 665c444 | yes | (OL), (SR), (PC), (CS) as named statements |

In prose only, as comparisons: ArithmeticTensorPricesPartII §8.1(c) ("the patch rule implies the compression property", found), PlanarPricesInPositiveCharacteristic §2.4 (c_m) (found), NoPatchRuleByDiagonalizationPartII §3.2 (the class (OL)) and §4.3 (the class (SR)) (found), NoPatchRuleByDiagonalization §§5.1 and 5.2 (found), and the planned NoPatchRuleByDiagonalizationPartIII §§2.4, 3.4 and 7.4 (a board text; not read, and no statement rests on it).

## The automatic checks

The dependency check:

    depcheck: 83 roadmaps, 330 edges, 0 problem(s)

No UPWARD and no CYCLE line. The section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalization (#7807 at 665c444); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7)
    sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Neither check reads an edge to NoPatchRuleByDiagonalizationPartVII, whose 116 citations (58 on needs lines, 58 in Dependencies paragraphs) carry no section sign; see the last section.

Ownership against open work: the objects this roadmap defines (well kits, ready cut decks, the overhead, budgets, the reset deck, the kit of a slab, the clipping predicate, parameters, sound and extended gates, tariffs, bounded alternatives, correct catalogs, the schedule, the plan, stages) were searched for in the roadmaps on main and at the open heads, and are stated by no other roadmap. The Lean file restates objects of NoPatchRuleByDiagonalization in its own namespace, with the same bodies as that roadmap's file where both declare them; no fully qualified name is shared.

The supplier addition: the one planned statement, environment sockets over any alphabet, is stated in this roadmap as 0.1, with the sentence saying that it belongs in NoPatchRuleByDiagonalization, Layer 3; that roadmap is still a pull request, so this is the place the rules give it. The README has no gap and no contract "to be provided".

## Verified sound

- Declarations read: 90 of 90, each beside its README statement and its elaborated type; the six theorems and the definitions of Layers 1, 4, 5, 6, 7 and 10 also beside the library's declarations (D/GrammarReset.lean, D/Clip.lean, D/GrammarExpand.lean, D/GrammarStep.lean, D/GrammarSpec.lean, D/PatchSpec.lean, D/DiskSpec.lean, D/SeparatorSpec.lean, D/Near.lean).
- Targets read: 44 of 44 sections, every line of the README.
- Locators verified: 44 of 44 Locator lines; every declaration they name was found in the cached file it is cited from (D/GrammarReset.lean, D/Clip.lean, D/GrammarExpand.lean, D/GrammarStep.lean, D/GrammarSpec.lean, D/GrammarSocket.lean, D/GrammarProject.lean, D/PatchSpec.lean, D/PatchLocal.lean and NoPatch.lean). PatchSpec.lean and PatchLocal.lean were read in the copies of an earlier commit of the repository, the only ones held.
- Checks tested: 48 of 48. The 41 that are arithmetic or a small example were recomputed by hand; for the 7 that report a computed run (4.2, 4.3, 4.4, 5.4, 6.3 and two of 10.1) the statement tested was proved from its route. None is false, none vacuous, none restates a definition.
- Sibling citations checked: 124 on needs lines (39 distinct sections of four roadmaps), and 6 in prose.
- Mathlib: `Fintype.prod_sum`, `Filter.atTop`, `Filter.comap`, `Filter.eventually_atTop`, `Filter.eventually_comap`, `Finset.abs_sum_le_sum_abs`, `Fintype.prod_sigma` and `Nat.card` are in the files the contracts name; the pinned Tau Ceti has no port map, local rule or patch rule.
- Policy: no pull-request number, no process narrative, no machine path, no `lemma`, no `set_option`; the pull request changes only this package's folder and its reports.
- Filed text: 13 sections compared, with the scope paragraph, the statements (G1)–(G10) taken from Part VII, the conventions, "Not in this part", the end goal and the sources (board issue 40846); departures: none. Each filed §N is Layer N and each lettered clause a section, by the map of the "Numbering" convention; statuses are carried (every Locator line names the declarations that prove the section in the library); the filed citation PlanarPricesInPositiveCharacteristic §1(b)(c_m) follows that text to §2.4 (c_m), and Part I §§1–11 to NoPatchRuleByDiagonalization §§1.1–4.3. Beyond the filed text: Layer 0 as a section of its own, 13.2, the Checks, and the Lean file.

## Not verifiable

- The counts of the computed Checks (2,072 instances in 4.2; 2,940 in 4.3; 2,000 in 4.4; 20,000 in 5.4; 1,029 in 6.3; the 604, 333 and 72 cases of 10.1): the runs are not in the package. The statements they test are proved in the routes, which I followed.
- The planned NoPatchRuleByDiagonalizationPartIII §§2.4, 3.4 and 7.4 and the two consumer sentences on the planned Parts IX and X: board texts I did not read. The constant read from Part III was verified at PlanarPricesInPositiveCharacteristic §2.2(e) instead.
- No Lean was run; the elaborated types are those produced for the file at this head.

## Source issues

- none

## For the human reviewers

- **Sequencing.** NoPatchRuleByDiagonalizationPartVII, cited 116 times without a section sign (27 sections), is a board design under review, absent from the merge order. All 27 sections exist at its head 795e3b0 and state what is used. The earlier repair recorded this as not actionable; the port needs that roadmap first.
- **Licence.** `Suggested.lean` restates declarations of github.com/openai/math (Apache-2.0, folder lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal): `Clip` and `clip_expands` keep the binder names of Clip.lean, `Params.Plan` the eleven fields of GrammarStep.lean, `reset` the hypotheses of GrammarReset.lean.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "189dded26aaf6aec53d4f8636915fdc1d80976c7", "job": "RT-NoPatchRuleByDiagonalizationPartVIII~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
