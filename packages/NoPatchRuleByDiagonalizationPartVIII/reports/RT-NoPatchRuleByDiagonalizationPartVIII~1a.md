<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43085#issuecomment-7968800653 -->
Red team round 1 pass a (claude) of 87e56e4

Verdict: accepted

**Source independence:** 9 passages compared with 1 source (the headers of GrammarReset, Clip, GrammarExpand and GrammarStep and the docstrings of Well, Ready, overhead, Params and Clip against the intros of Layers 2, 4, 6 and 9, 1.1–1.3, 5.1 and 4.1), none shared beyond four consecutive words; largest share OAI26lib, 44 of 44 locators; contents compared with OAI26lib (its four files and their fourteen headed parts): independent — Layers 1, 5, 6 and 7 each join two parts, Layer 1 takes the head and the tail of one file, Layers 0 and 13 have no part of their own, and the order 4 → 5 → 6 → 7 → 8 → 9, 7 → 10 → 11 and 10 → 12 → 13 is forced by the needs lines of 5.4, 6.1, 7.3, 8.1, 9.1, 10.1, 11.1, 12.1 and 13.1.

**Research link:** 13.1 is the input (I2_φ) of the diagonal argument of NoPatchRuleByDiagonalization; its conclusion, the failure of the patch rule, is used by the formal library of OpenAI (2026) for its statements on divisor classes of surfaces over finite fields and on Ш and rank over function fields. Rests on the README Summary and OAI26lib (GrammarStep).

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): every headline is a declaration of the OpenAI mathematics collection (github.com/openai/math, unrefereed, read at commit 25d68c0), which meets the tests of published mathematics, personal mathematics (author OpenAI, not the pull request's) and importance. Field: mathematics (combinatorics of port maps), verified from the statements.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. Five small corrections and two format notes, none blocking. Every statement of the README was recomputed or compared with the formal library at its locator, every Check was evaluated, and the Lean file was compared with the base roadmap's file and with the library. One dependency cannot be checked from here and is for the human reviewers: the fifty-eight citations of NoPatchRuleByDiagonalizationPartVII on the needs lines point to a roadmap that is neither on main nor an open pull request (settled as not actionable in the last repair; not re-raised).

## Findings

None.

## C01 — The statement on environment sockets in the Lean file holds by unfolding the definitions and one use of the involution, so as an acceptance test it asks for nothing

`realises_envSocket_iff` (with its definition `envSocket`) is not one of the headline theorems the Summary lists, and its proof is two lines in each direction. Writing c_v for the centre of E_v and (v′, i′) for the partner of (v, i), the socket equation at the dart (v, i) is the pair of equations "E_v records (c_(v′), i′) at i" and "E_(v′) records (c_v, i) at i′". The first, over all darts, is the right-hand side of the statement by definition of the environment; the second is the first read at the partner, by the involution. The library's own proof at the locator of 0.1 (OAI26lib, GrammarSocket, Map.match_env; OAI26lib GrammarSocket line 271) is a `rfl`, a `congrArg` and a `simp`. A file that states the roadmap's deep results is diluted by it.

Smallest change: delete `envSocket` and `realises_envSocket_iff` from `Suggested.lean`, and the corresponding bullet of its module docstring and the words "and environment sockets 0.1" of the Formal statements convention; the README keeps 0.1 as a target with its two Checks. If it is kept as a sanity check that the Lean `PortMap.env` and `PortMap.Realises` fit together, say so in its docstring.

## C02 — The last sentence of "Scope and ownership" says that no statement of the roadmap is unconditional in the classes, and most of them are

A reader takes "No statement here is unconditional in the classes" (line 958) to mean that every statement takes a class as a hypothesis. Layers 0, 1, 3, 4, 5, 6, 8, 10 and 12 take none (clipping 4.4, the tariff lemma 5.4 and the plan at large scales 12.1 are stated without any class), and the Check "Where the classes enter" of 13.1 says so itself. What is meant is that no statement here discharges a class.

Smallest change: "No statement here discharges a class: 13.1, 13.2 and the sections that say "given (PC)", "given (OL)" or "given (SR)" take the classes as hypotheses, and no explicit value of T₀ is stated."

## C03 — The Check "Where the classes enter" of 13.1 says that (CS) enters in 13.1 only, and 13.2 takes it in the same way

In the Check of 13.1 (line 900), "(CS) in 13.1 only" is contradicted two sections later: the route of 13.2 opens with "(CS) at the shrink 12·2^(p+1) gives K ≥ 1 and σ", the same step. The same list names 11.3 for (PC) but not for (OL) and (SR), which 11.3 and 11.5 also take ("given (PC), (OL) and (SR)"), so a reader cannot tell whether the list is of the statements that carry a class or of the routes that use one directly.

Smallest change: "(CS) in 13.1 and 13.2 only", and either add 11.3 and 11.5 to the lists of (OL) and (SR) or say that the lists name the routes that use a class directly, the later sections inheriting it.

## C04 — The Summary calls DivisorClassesOnSurfacesOverFiniteFields a planned roadmap, and it is an open roadmap that stands in the merge order

The first sentence of the Summary (line 3) describes an earlier state: DivisorClassesOnSurfacesOverFiniteFields is now an open roadmap pull request and is listed in the merge order before this roadmap; ZerosOfEllipticLFunctions and RankAndOrderOfVanishing, also open roadmaps, are named in the same sentence without "planned". Smallest change: drop "planned" and write "the two statements that DivisorClassesOnSurfacesOverFiniteFields makes".

## C05 — The "Numbering" convention explains a way of citing this roadmap (§2(b)(i), §9(d)) that no roadmap in the repository uses

The bullet (line 25) says that "the later parts of this roadmap cite" Layer N as §N and section N.m as §N(x). No roadmap on main or at an open head cites this roadmap in that form; roadmaps cite a section by its id (§2.2, §9.4). A reader of the repository has no text in which to find the lettered citations, and cannot tell what "the cited sections" of the last sentence are. If the bullet is meant as a dictionary for the parts still to be written, would it read better as one sentence saying so ("a text that cites this part by layer and lettered clause means: …"), or be left out, since those parts will cite by section id when they are written? The sentence "Layer 0 and 13.2 are added to the cited sections" describes how the text was made and can go in either case.

## N01 — The Examples line of Layer 2 lists "the message bounds at w = 4", and no Check or example of the layer works them out

Section 2.1 has a route and no Check. A Check that would be worth the line: at K = 0 and w = 4 the bound 16·#records ≤ 2^((K+1)w+4) = 2^8 meets 2^((K+1)·2w) = 2^8 exactly, so w ≥ 4 cannot be lowered there; at heat 0, 8·2^w ≤ 2^(2w) holds from w = 3 on.

## N02 — The route detail of 6.1 uses the monotonicity of smallness in the width and cites NoPatchRuleByDiagonalization §3.2 for it, which the needs line of 6.1 does not list

Add `NoPatchRuleByDiagonalization §3.2` to the needs line of 6.1 and to its sentence in the Dependencies of Layer 6.

## Headline theorems and the Lean file

| headline (README) | where | in `Suggested.lean` |
| --- | --- | --- |
| The compression input: given (PC), (OL), (SR), (CS), PR_φ implies CP_φ in every reading | 13.1 | `compression_input`; its form for every t, 13.2, `compression_every_t` |
| One round on a bundle | 9.3, 9.4 | not stated; the module docstring names it and what it lacks (correct catalogs and their outputs: descriptors, windows and substitution, alternatives, the expanded deck). Accepted: these are the catalog construction of another roadmap, not a few simple definitions |
| Clipping | 4.4, 4.3 | `clip_expands`, `clip_dyadic` |
| The reset | 2.3 | `reset` |
| (support) the plan at large scales | 12.1 | `plan_eventually` |
| (not a headline) environment sockets | 0.1 | `realises_envSocket_iff`: see C01 |

No `set_option`, no `lemma`, no sorry'd data, no `True` placeholder, no hypothesis that contains its conclusion; seven `sorry`, all in theorem bodies. Every import names a module that exists at the pinned Mathlib (checked file by file); nothing is imported from Tau Ceti or from another roadmap. No declaration has the fully qualified name of a declaration of another roadmap's file (all are in the namespace of this roadmap); the definitions shared with the base roadmap's file have the same bodies there (25 shared names compared: 23 identical token for token, `PortMap.Connected` differs in a bound variable's name and `Scale.N` writes B(10⁶) for L).

## Declarations of `Suggested.lean` (92)

| declaration | kind, line | context | values computed, comparison |
| --- | --- | --- | --- |
| `Reading` | inductive, 60 | Conventions; none | same body as the declaration of that name in the Suggested.lean of NoPatchRuleByDiagonalization at its open head (compared token by token) |
| `Reading.weight` | def, 69 | Conventions; none | ω(−1): dyadic 1/2, modulo 2: 0; same body as the declaration of that name in the Suggested.lean of NoPatchRuleByDiagonalization at its open head (compared token by token) |
| `Reading.modulus` | def, 74 | Conventions; none | 2 and m; same body as the declaration of that name in the Suggested.lean of NoPatchRuleByDiagonalization at its open head (compared token by token) |
| `Reading.Expands` | def, 80 | Conventions; `{J} [Fintype J]` | 3 = 2·1 + 1·1 expands dyadically as ((1,1),(0,1)), not modulo 2 (an exponent is 1); same body as the declaration of that name in the Suggested.lean of NoPatchRuleByDiagonalization at its open head (compared token by token) |
| `Reading.Near` | def, 86 | Conventions; none | |u − u′ − μz| ≤ ε; same body as the declaration of that name in the Suggested.lean of NoPatchRuleByDiagonalization at its open head (compared token by token) |
| `err` | def, 92 | Conventions; none | err(2) = 1/4 |
| `Scale` | structure, 96 | Conventions; none | 10^5000 ≤ f < T, T^f < 2^T; same body as the declaration of that name in the Suggested.lean of NoPatchRuleByDiagonalization at its open head (compared token by token) |
| `Scale.B` | def, 110 | `variable (s : Scale)` | B(0) = 1, B(1) = 2^T |
| `Scale.N` | def, 113 | `(s : Scale)` | 2^B(10^6); the base file writes 2^L with L = B(10^6): equal |
| `Scale.D` | def, 116 | `(s : Scale)` | N² |
| `PortMap` | structure, 124 | `(V : Type*)` | involution of V × Fin 4; same body as the declaration of that name in the Suggested.lean of NoPatchRuleByDiagonalization at its open head (compared token by token) |
| `wedge` | def, 130 | none | wedge((1,0),(0,1)) = 1 |
| `area` | def, 133 | none | unit square (1,0),(0,1),(−1,0),(0,−1): 2 |
| `totalArea` | def, 138 | `{V} [Fintype V]` | sum over vertices of the area in port order |
| `PortMap.Connected` | def, 147 | `{V : Type*} (G : PortMap V)` | empty map connected; two isolated vertices not |
| `PortMap.IsFlow` | def, 152 | `(G)` | vertex sums 0, u(partner d) = −u(d) off the list; same body as the declaration of that name in the Suggested.lean of NoPatchRuleByDiagonalization at its open head (compared token by token) |
| `PortMap.IsDisk` | def, 157 | `(G) [Fintype V]` | one vertex, four stubs, list of the four darts in port order: both sides equal |
| `PortMap.LiftsOpenly` | def, 162 | `(G) [Fintype V]` | empty list: the zero flow lifts it |
| `PortMap.IsPanel` | def, 169 | `(G) [Fintype V] {b}` | one vertex, four stubs, terminal 0, b = 1: a panel; b = 0 allowed; the empty map is not a panel for b ≥ 1 |
| `PortMap.LimitedBy` | def, 176 | `(G) [Fintype V]` | ports 0,1 and 2,3 paired: limited by 0; ports 0,2 and 1,3 paired: by 2, not by 1 (PlanarPricesInPositiveCharacteristic §2.2, Checks) |
| `PortMap.IsConnectedPartition` | def, 182 | `(G) {I}` | path u–v–w: {u,v},{w} yes; {u,w},{v} no |
| `PortMap.SparseUpTo` | def, 188 | `(G)`; I : Type | 200(#s + k) arcs, ordered pairs of distinct blocks; equal to the bound over finite index types |
| `PortMap.IsCut` | def, 197 | `(G) [Fintype V] {I}` | keys 0,0,2 on u–v, w with names 0,1,2: a cut; keys 2,2,0: not (no vertex named 2 in the block) |
| `PortMap.env` | def, 206 | `(G) {Λ}` | vertex with ports 0,1 paired: records (λ,1),(λ,0),(λ,2),(λ,3) |
| `PortMap.Passes` | def, 210 | `(G) {Λ}` | empty map: every test passes |
| `IsRootMark` | def, 216 | `{b}` | b = 0: no root mark |
| `PanelCertificate` | structure, 222 | `(M b : ℕ)` | M = 0, b ≥ 1: the empty alphabet meets the three clauses (no panel has ≤ 0 vertices); clauses as PlanarPricesInPositiveCharacteristic §2.2(d) |
| `SeparatorScheme` | structure, 245 | `(M a K : ℕ)` | K = 0 and M ≥ 1: no scheme (a one-vertex map has no cut of block size 0), so `reset` is vacuous at K = 0 |
| `OpenLiftClass` | def, 262 | none | statement of PlanarPricesInPositiveCharacteristic §2.2(a); S empty satisfied by the zero flow |
| `SparseMinorClass` | def, 268 | none | statement (b) |
| `PanelCertClass` | def, 272 | none | b ≥ 1 kept: at b = 0 the first and third clauses would contradict on the vertex with four stubs |
| `SeparatorClass` | def, 277 | none | K ≥ 1 kept |
| `LocalRule` | structure, 285 | none | same body as the declaration of that name in the Suggested.lean of NoPatchRuleByDiagonalization at its open head (compared token by token) |
| `LocalRule.Small` | def, 298 | none | weight 2 small at no width; same body as the declaration of that name in the Suggested.lean of NoPatchRuleByDiagonalization at its open head (compared token by token) |
| `PortMap.partitionFunction` | def, 307 | `{V} [Fintype V] {s}` | one state of weight −1, messages (0,0), no leg: −1; same body as the declaration of that name in the Suggested.lean of NoPatchRuleByDiagonalization at its open head (compared token by token) |
| `Piece` | structure, 318 | `(s : ℕ)` | at most 3s vertices, connected, disk along the legs; same body as the declaration of that name in the Suggested.lean of NoPatchRuleByDiagonalization at its open head (compared token by token) |
| `Piece.value` | def, 336 | `{s}` | same body as the declaration of that name in the Suggested.lean of NoPatchRuleByDiagonalization at its open head (compared token by token) |
| `PatchRule` | def, 345 | `(φ)` | quantifiers ∀K ∃M>0 ∀L,H>2M ∀ᶠw; s > 0; agrees with OAI26lib PatchSpec (PatchRule, Patch.CanExpand) read at the commit; same body as the declaration of that name in the Suggested.lean of NoPatchRuleByDiagonalization at its open head (compared token by token) |
| `sockets` | def, 367 | `{R κ V : Type*}` | same body as the declaration of that name in the Suggested.lean of NoPatchRuleByDiagonalization at its open head (compared token by token) |
| `Balanced` | def, 371 | same | sockets (a,b),(b,a),(c,c),(c,c): balanced; same body as the declaration of that name in the Suggested.lean of NoPatchRuleByDiagonalization at its open head (compared token by token) |
| `PortMap.Realises` | def, 376 | same | stub carries a socket of two equal keys; same body as the declaration of that name in the Suggested.lean of NoPatchRuleByDiagonalization at its open head (compared token by token) |
| `Assembles` | def, 383 | `{b} {R κ : Type}` | at most one root and ≥ 1 record, as OAI26lib GrammarKnit (Knit.sound) |
| `IsConfiguration` | def, 394 | `{R κ}` section, `{b}` | one record with terminal 0 and self-reverse sockets: {r} a configuration at its bit, {r, r} not (two roots) |
| `Kit` | structure, 404 | `(b : ℕ) (Δ : Type)` | weights in {−1,0,1}; heat a field; no b ≥ 1 in the structure (carried by the statements) |
| `Kit.Assembles` | def, 431 | `{b} {Δ} (U)` | unfolds to `Assembles` |
| `Kit.IsConfig` | def, 435 | same | unfolds to `IsConfiguration` |
| `Kit.cost` | def, 439 | same | sum of charges |
| `Kit.weightOf` | def, 442 | same | product of weights |
| `Kit.Refines` | def, 447 | `(U) (L : Kit b Δ)` | fields of OAI26lib GrammarProject (Proj, Kit.Refines): terminal, bit, charge, heat, weight kept, reverse sockets to reverse sockets, ∃! lift of each configuration; a deck with one record and two states does not refine its record (two lifts) |
| `Deck` | structure, 459 | `(b) (Δ : Type)` | rule weights in {−1,0,1} (OAI26lib: Deck.cheap) |
| `Deck.Assembles` | def, 486 | `{b} {Δ} (L)` | unfolds to `Assembles` |
| `Deck.IsStructConfig` | def, 490 | same | unfolds to `IsConfiguration` |
| `Deck.fullKit` | def, 496 | same | socket ((k,h),(k′,h′)); a state with message (0,1) at a stub of key 2 gives ((2,0),(2,1)), not self-reverse (Check of 1.5) |
| `CutDeck` | structure, 515 | `(b) (Δ) (ρ K : ℕ)` | peer of the first key is the part; guarantee on realised structural configurations |
| `CostGate` | structure, 532 | `(Δ : Type)` | slopes, limits, τ |
| `CostGate.Accepts` | def, 545 | `{Δ} (Γ)` | Γ₀ (slope 1, limit 0): accepts (j, 0) iff j ≤ 0 |
| `CostGate.coeff` | def, 548 | same | at c(τ) = 1: j = −1 gives 1 in both readings; j = −2 gives 1/2 and 0 |
| `bundleValue` | def, 556 | `(φ) {Δ I : Type} [Fintype I] {b : I → ℕ}` | I empty: κ(j, 0); a `finsum`, finite for kits with the assembly condition |
| `Slab` | structure, 563 | `(b : ℕ)` | fields as OAI26lib GrammarSpec (Slab) |
| `Slab.value` | def, 585 | `{b} (S)` | one-vertex slab, weights 1, −1, bits 0, 1: S(0) = 1, S(1) = −1 |
| `Slab.Within` | def, 594 | same | ≤ n vertices, rules small at w |
| `HasCompression` | def, 604 | `(φ) (s) (z t) {A : Type} {b : A → ℕ}` | clause by clause OAI26lib GrammarSpec (Grammar.Compression, Grammar.Tiny); I empty, j = 0 forces the gate to accept (0, 0) |
| `CompressionProperty` | def, 624 | `(φ)` | t ≥ 100, b_a ≥ 1, as OAI26lib GrammarSpec (HasCompression) |
| `envSocket` | def, 633 | `{Λ : Type*}` | ((centre, i), record at i) |
| `realises_envSocket_iff` | theorem, 640 | `{Λ V : Type*} [Fintype V]` | both directions derived by hand from the two components of the socket equation and the involution; see C01 |
| `Kit.Well` | def, 650 | `{b} {Δ} (U) (K w Z A)` | heats 0,1,1,1 at w = 1: 1 ≤ 2, 4 ≤ 4; heats 0,0,0: 3 > 2 fails; fields of OAI26lib GrammarReset (Well) |
| `CutDeck.Ready` | def, 660 | `{b} {Δ} {ρ K} (L) (w Z A)` | K = 0: vocabulary clause 1 ≤ 2^w; seven clauses of OAI26lib GrammarReset (Ready) |
| `overhead` | def, 668 | `(K σ A Z d)` | (1,0,0,0,0): ℓ = 2^1002, value 2^5018 + 2; K = 0: 1; equal to OAI26lib GrammarReset (overhead) after reassociation |
| `reset` | theorem, 679 | explicit: `hPC`, `U.Assembles`, `1 ≤ b`, `[Fintype Δ]`, well, `4 ≤ w`, `b ≤ A`, scheme, overhead | hypotheses of OAI26lib GrammarReset (reset), whose kits carry b > 0 and the assembly condition as fields; message bounds 2^((K+1)w+4) ≤ 2^((K+1)·2w) need (K+1)w ≥ 4, sharp at K = 0, w = 4; K = 0 with A ≥ 1 is vacuous (no scheme); for K ≥ 1 the hypotheses are met by any kit with the assembly condition once w is large, given a scheme |
| `Clip` | def, 690 | `{I} [Fintype I]` | I empty: −LwN ≤ d ≤ 0; same three clauses as OAI26lib Clip (Clip) |
| `clip_dyadic` | theorem, 700 | explicit binders, real x | 2,930 random instances in exact rationals (B ∈ {1,2}, C = w = 1, L ∈ {24B, 24B+3}, N ≤ 3, d down to −LN−1): 0 failures; L = 2 with B = C = 2: 3/2 against 0, distance 1/2 > 1/4, fails as the Check says |
| `clip_expands` | theorem, 714 | explicit binders, `(φ)` | modulo 3: 20 − 2 = 18 ≡ 0; d < 0: both sides 0; d = 0: every tuple kept as Lw ≥ 1 |
| `Params` | structure, 727 | none | a, K ≥ 1 |
| `Params.q` | def, 742 | `(P : Params)` | (2,1,0): 16; (1,1,0): 8 |
| `Params.beta` | def, 745 | same | 1536; 384 |
| `Params.gamma` | def, 748 | same | 3072; 768 |
| `Params.F` | def, 751 | same | 2000 |
| `Params.C` | def, 754 | same | 28004 |
| `Params.lam` | def, 757 | same | 688,275,456 = 8·3072·28006 |
| `Params.eta` | def, 760 | same | 4,228,764,401,664 |
| `Params.depth` | def, 763 | same | 2λ·2w·N |
| `ExpansionClause` | def, 774 | `(φ) (K M lam eta W)` | the body of `PatchRule` under its filter, token for token |
| `Params.buffer` | def, 791 | `(P) (w)` | (2,1,0), w = 1: 16 + 3072 + 2·4,228,764,401,664 |
| `Scale.area` | def, 797 | `(s) (p r)` | 12^r·B(p) |
| `Scale.width` | def, 800 | `(s) (t r)` | width(T) = B(t + 13) |
| `dim` | def, 803 | `(r)` | dim(r) + 4 = dim(r + 1) |
| `Params.cap` | def, 810 | `(P) (s) (t r)` | (K+2)^r·B(t+50) |
| `Params.quota` | def, 813 | `(P) (s) (z r)` | quota(0) = N·B(p+z+2) under a = 2^(p+1); natural subtraction T − r: quota(r) = quota(T) for r ≥ T, as the README's ∸ |
| `Params.Plan` | def, 816 | `(P) (φ) (s) (p z t σ)` | eleven conjuncts in the order of OAI26lib GrammarStep (Plan); (8) at width 2W |
| `plan_eventually` | theorem, 836 | explicit `ha`, `hE` | each of the eleven conditions rederived (table below, 12.1); statement of OAI26lib GrammarStep (Params.plan) |
| `compression_input` | theorem, 846 | explicit four classes | route of 13.1 against OAI26lib GrammarStep (PatchImpliesCompression.stepFlavor): (CS) at 12·2^(p+1), PR at K, parameters (2^(p+1), K, M) |
| `compression_every_t` | theorem, 854 | explicit four classes and `hPR` | the same term with t ≥ 100 discarded; t = 0: width B(0) = 1 |

## Targets of the README (44 sections) — the adversarial pass

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.1 environment sockets | one vertex, ports 0,1 paired, 2,3 stubs; keys without ports on four stubs | sockets ((λ,0),(λ,1)), ((λ,1),(λ,0)), ((λ,2),(λ,2)), ((λ,3),(λ,3)), distinct; without ports all four are (λ,λ) and the map pairing 0,1 realises them while its environment records (λ,1) at port 0 | iff holds; both Checks true | C01 (Lean only) |
| 1.1 well kits | heats 0,1,1,1 and 0,0,0 at w = 1 | 1 ≤ 2 and 4 ≤ 4; 3 > 2 | Check true | none |
| 1.2 ready cut decks | K = 0; K ≥ 1 | (#rec + 2)^0 = 1; #rec ≤ 2^w − 2 | Check true | none |
| 1.3 overhead | (1,0,0,0,0); K = 0 | ℓ = 4·2^1000 = 2^1002; 2^1002·2^4016 + 2 = 2^5018 + 2; 1 | Checks true; monotone factor by factor | none |
| 1.4 volumes, bills, budgets | I empty; q = 0 | volume 0, bill 0, exponent j; mass_0 counts heat-0 records (0⁰ = 1) | Checks true | none |
| 1.5 accounting | (v) at N = 0; (v) exponent; (iv) one record with message (0,1) at a stub; (vi) | one tuple = 2^0; (2^w)^(N + #I) ≤ 2^(2wN) as #I ≤ Σb ≤ N; socket ((2,0),(2,1)) has no reverse, so weight 0, no lift, budget at N = 0 with volume_1 = 1; 8·2^((K+1)w) = 2^((K+1)w+3) | all six clauses and both Checks true | none |
| 2.1 reset deck | K = 0, w = 4; heat 0, w = 3 | 2^((K+1)w+4) = 2^8 = 2^((K+1)·2w); 2^(w+3) = 2^6 = 2^(2w) | bounds hold, sharp | N01 |
| 2.2 tiles certify | two copies of the root tile on two isolated vertices; V empty; label and tile counts | realised by (i), not connected, names equal; empty family realised by the empty map, not a panel; labels ≤ (b+1)·2(K+1)(2Z+1)^#Δ·(A+b+2)^1000·(A+2)^σ ≤ ℓ as b ≤ A, tiles ≤ ℓ·(4ℓ)^4 | (i)–(v) and both Checks true | none |
| 2.3 reset theorem | K = 0, A ≥ 1 | no separator scheme of block size 0 on a one-vertex map: hypothesis empty | true (vacuous at K = 0, proper for K ≥ 1) | none |
| 3.1 kit of a slab | one-vertex slab, states of weight 1, −1; message (0,1) at port 2; A·2^u ≤ 2^w | S(0) = 1, S(1) = −1; socket not self-reverse, S(1) = 0; #{heat ≤ h} ≤ A·2^u ≤ 2^w ≤ 2^((h+1)w) | true | none |
| 3.2 initial gate | j = 1; I empty; q = 0 | Γ₀ rejects (1,0): 0 against 2·ΠS; both sides ω(j); masses 1 at heat 0 for every q | true | none |
| 4.1 Clip | I empty | −LwN ≤ d ≤ 0 | Check true | none |
| 4.2 clipping lemma | I = {1}, N = B = L = w = 1, d = 0, e = −5 | Clip holds; d + e = −5 < −2 | lemma rederived; negative control true | none |
| 4.3 dyadic clipping | 2,930 random instances; d = −25 at L = 24; L = 2 at B = C = 2 | 0 failures in exact rationals; 2^(−25) ≤ 1/2; 3/2 at distance 1/2 > 1/4 from 2ℤ | true; each step of the route rederived (low part ≤ 2^(−2B(C+2)w), group bound 2^(−CwN−N), 2^N groups) | none |
| 4.4 clipping in every reading | 4·5 modulo 3; d < 0; d = 0 | 20 − (1·2 + 0·2) = 18 ≡ 0; ω(d) = 0 both sides; Clip(…; 0, 0) holds as Lw ≥ 1 | true | none |
| 5.1 parameters | (2,1,0); (1,1,0) | q 16, β 1536, γ 3072, F 2000, C 28004, λ 688,275,456, η 4,228,764,401,664; q 8, β 384, γ 768 | Check true | none |
| 5.2 sound gates | Γ₀; the gate of a compression | slope 1, limit 0; acceptance at τ is c(τ) + j ≤ 0 | true | none |
| 5.3 extended gate, tariffs | N = 0, c(τ) = −3, j = −4 with slope +1 at neg | would accept although the exponent is −7 | sign Check true | none |
| 5.4 tariff lemma | 20,000 random instances with small λ, γ; the witness with j = 1; w = 0, N = 1 | 0 mismatches between acceptance by Γ⁺ and the three conditions; tariff (−3; 2, 3, 0, −4), accepted, exponent −3 = −2 + (−1); limit 1 at vol > S = 0 | (i)–(iii) and the Checks true | none |
| 6.1 allowances, bounded alternatives | (K+1)·2w against bits(w) | ≤ 1000(K+1)·2w | true | N02 |
| 6.2 expansion clause | modulo m, W ≥ 1 | (−λ′+M)W < 0 < η′W as λ′ > 2M ≥ M | Check true; the clause is the body of PR_φ of NoPatchRuleByDiagonalization §3.2 | none |
| 6.3 cooled and fresh alternatives | 1,029 cases of the cooled mass bound; five cold records, one port, a = 1; w = 0; the mild window | 0 violations of 4a·mass(α) ≤ mass(d) + 4aK·terms(d); 20 > 17; at w = 0 low + high ≥ 1 always, so heat K; not low gives e > −λw ≥ (−λ+M)·2w as λ ≥ 2M | true | none |
| 6.4 correct catalogs | — | choice of 6.3 with tariffs | true given 6.3 | none |
| 7.1 sizes | — | Σ size(α) ≤ 12·#back(u) ≤ 12A | true | none |
| 7.2 records | h = 0 | 2^w·2^(4w)·2^w = 2^(6w); 6 + 2000 ≤ 4096 | true | none |
| 7.3 charges | the five kinds of coordinate | KZ, KZ, K·q^K ≤ Z, γ ≤ Z, KZ + (η+M)·2w ≤ (K+1)Z | all ≤ (K+2)Z | none |
| 7.4 output is well | — | (K, 4096w, (K+2)Z, 12A) from 7.1–7.3 | true | none |
| 7.5 factor bound | — | 2^(F·2w·12K) ≤ 2^(C·2w) as C − 12KF = 2F + 4 | true | none |
| 8.1 joint value | (2,1,0) | C − 2F = 12KF + 4 ≥ 4; 2F·2wN + 4·2wN ≤ C·2wN | true | none |
| 8.2 joint shrink | — | 3N + β(Σlow + Σhigh) ≤ 3N + N/2 + N/2 = 4N; lower bound −2λ·2w·N | true | none |
| 9.1 fibre estimate | — | parts ≤ volume ≤ N; ρΣk ≤ N; boundary data ≤ 2^(2·bits(w)·N) | hypotheses of 8.1 met | none |
| 9.2 acceptance and volume | — | 5.4(ii) gives (i); 8.2 gives (ii) | true | none |
| 9.3 budget of the outputs | a = 1 | N ≤ N′: no drop | true; Check true | none |
| 9.4 bundle values across a round | I empty | κ_Γ(j,0) against κ_(Γ⁺)(j,0): differ only for j < −λ·2w·N (j > 0 excluded by soundness), difference 2^j < 2^(−2N) dyadically, 0 modulo m; 2wN + 2N ≤ 8wN | true; Check true | none |
| 10.1 schedule and plan | 4096^T; (11) at K = 1, t = 0, T = 8, 9; counts of toy cases | B(12); 412.7 > 256, 464.3 ≤ 512; 3·3·6·4·3·8 = 5,184, 624 − 20 = 604, 351 − 18 = 333 | unfolded forms and Checks true | none |
| 10.2 schedule lemma | r ≥ T | quota constant from T on; a^T·B(1) = B(p+2) ≥ B(p) | true | none |
| 11.1 stages | — | definition | — | none |
| 11.2 initial stage | — | #Δ = 1 = dim(0); (3) gives well at width B(t+1); (Σb)·B(p) ≤ quota(0) | true | none |
| 11.3 advance | — | w ≥ 12K ≥ 12 ≥ 4; #Δ + 4 ≤ dim(r+1); err(quota(r)), err(2·quota(r)) give err(quota(r+1)) as quota(r+1) < quota(r) | true | none |
| 11.4 final stage | — | (9), (10), (11) give the size conditions; exponent in [−D, 0] | true | none |
| 11.5 compression under the plan | — | b_x ≤ B(p) ≤ area(r) | true | none |
| 12.1 plan at large scales | the degree count; the threshold at p = 0 | profile factor 23, certificate factor 23, ℓ 47, overhead 101, the quantity of (6) 15 (recomputed by the rules of the route, in the grouping of OAI26lib GrammarStep line 655–668); log₂K = 786432·log₂1025 + log₂193 = 7,865,435.04 | true; Checks true | none |
| 13.1 compression input | route against OAI26lib GrammarStep line 709–717 | (CS) at 12·2^(p+1); PR at K; parameters (2^(p+1), K, M); 12.1; 11.5 | true as far as the classes and the cited sections hold | C03 (a Check) |
| 13.2 compression for every t | t = 0 | B(0) = 1: two states, messages in {0,1}² | true | none |

Checks tested: 47 of 47; none vacuous; one carries an inaccurate clause (C03); the others are true as computed.

## Supplier citations of the needs lines

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | NoPatchRuleByDiagonalization §3.3 | open head 665c444 | yes | sockets, realisation, (a)(i)–(ii), kits with heat, decks, full kits |
| 0.1 | PlanarPricesInPositiveCharacteristic §2.2 | open head 031ad26 | yes | environments and tests; (d) panel certificates with (M + b + 2)^1000 letters and three clauses; (e) separator schemes |
| 1.1 | NoPatchRuleByDiagonalization §3.3 | open head 665c444 | yes | sockets, realisation, (a)(i)–(ii), kits with heat, decks, full kits |
| 1.1 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations, costs, gates, κ_φ, bundle values, slabs, compressions with their size conditions, CP_φ |
| 1.2 | NoPatchRuleByDiagonalization §3.2 | open head 665c444 | yes | local rules, smallness, partition functions, pieces, PR_φ with the clause named E here |
| 1.2 | NoPatchRuleByDiagonalizationPartVII 9.1 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 1.4 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations, costs, gates, κ_φ, bundle values, slabs, compressions with their size conditions, CP_φ |
| 1.4 | NoPatchRuleByDiagonalizationPartVII 1.1 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 1.5 | NoPatchRuleByDiagonalization §3.3 | open head 665c444 | yes | sockets, realisation, (a)(i)–(ii), kits with heat, decks, full kits |
| 1.5 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations, costs, gates, κ_φ, bundle values, slabs, compressions with their size conditions, CP_φ |
| 1.5 | NoPatchRuleByDiagonalizationPartVII 2.1 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 1.5 | NoPatchRuleByDiagonalizationPartVII 2.2 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 1.5 | NoPatchRuleByDiagonalizationPartVII 3.3 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 1.5 | NoPatchRuleByDiagonalizationPartVII 4.1 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 1.5 | NoPatchRuleByDiagonalizationPartVII 4.2 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 1.5 | NoPatchRuleByDiagonalizationPartVII 8.1 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 1.5 | NoPatchRuleByDiagonalizationPartVII 8.2 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 2.1 | NoPatchRuleByDiagonalization §3.2 | open head 665c444 | yes | local rules, smallness, partition functions, pieces, PR_φ with the clause named E here |
| 2.1 | NoPatchRuleByDiagonalization §3.3 | open head 665c444 | yes | sockets, realisation, (a)(i)–(ii), kits with heat, decks, full kits |
| 2.1 | NoPatchRuleByDiagonalization §4.1 | open head 665c444 | yes | (PC), (OL), (SR), (CS) as named statements |
| 2.1 | NoPatchRuleByDiagonalizationPartVII 3.2 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 2.1 | NoPatchRuleByDiagonalizationPartVII 9.1 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 2.1 | PlanarPricesInPositiveCharacteristic §2.2 | open head 031ad26 | yes | environments and tests; (d) panel certificates with (M + b + 2)^1000 letters and three clauses; (e) separator schemes |
| 2.2 | NoPatchRuleByDiagonalization §2.1 | open head 665c444 | yes | flows, disks, open lifts, panels with b terminals (terminals at distinct vertices) |
| 2.2 | NoPatchRuleByDiagonalization §2.3 | open head 665c444 | yes | cuts of shrink a and block size K for names |
| 2.2 | NoPatchRuleByDiagonalization §3.3 | open head 665c444 | yes | sockets, realisation, (a)(i)–(ii), kits with heat, decks, full kits |
| 2.2 | NoPatchRuleByDiagonalizationPartVII 1.1 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 2.2 | NoPatchRuleByDiagonalizationPartVII 2.1 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 2.2 | NoPatchRuleByDiagonalizationPartVII 2.4 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 2.2 | NoPatchRuleByDiagonalizationPartVII 3.1 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 2.2 | NoPatchRuleByDiagonalizationPartVII 3.2 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 2.2 | NoPatchRuleByDiagonalizationPartVII 9.1 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 2.2 | PlanarPricesInPositiveCharacteristic §2.2 | open head 031ad26 | yes | environments and tests; (d) panel certificates with (M + b + 2)^1000 letters and three clauses; (e) separator schemes |
| 2.3 | NoPatchRuleByDiagonalization §4.1 | open head 665c444 | yes | (PC), (OL), (SR), (CS) as named statements |
| 3.1 | NoPatchRuleByDiagonalization §2.1 | open head 665c444 | yes | flows, disks, open lifts, panels with b terminals (terminals at distinct vertices) |
| 3.1 | NoPatchRuleByDiagonalization §3.2 | open head 665c444 | yes | local rules, smallness, partition functions, pieces, PR_φ with the clause named E here |
| 3.1 | NoPatchRuleByDiagonalization §3.3 | open head 665c444 | yes | sockets, realisation, (a)(i)–(ii), kits with heat, decks, full kits |
| 3.1 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations, costs, gates, κ_φ, bundle values, slabs, compressions with their size conditions, CP_φ |
| 3.1 | NoPatchRuleByDiagonalizationPartVII 1.1 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 3.1 | NoPatchRuleByDiagonalizationPartVII 5.1 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 3.1 | NoPatchRuleByDiagonalizationPartVII 5.2 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 3.2 | NoPatchRuleByDiagonalization §1.1 | open head 665c444 | yes | readings, ω_φ, μ_φ, expansion; the two proofs that split by the reading are named there |
| 3.2 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations, costs, gates, κ_φ, bundle values, slabs, compressions with their size conditions, CP_φ |
| 4.3 | NoPatchRuleByDiagonalization §1.2 | open head 665c444 | yes | nearness, err, (b)(i)–(iv) |
| 4.4 | NoPatchRuleByDiagonalization §1.1 | open head 665c444 | yes | readings, ω_φ, μ_φ, expansion; the two proofs that split by the reading are named there |
| 4.4 | NoPatchRuleByDiagonalization §1.2 | open head 665c444 | yes | nearness, err, (b)(i)–(iv) |
| 5.2 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations, costs, gates, κ_φ, bundle values, slabs, compressions with their size conditions, CP_φ |
| 5.3 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations, costs, gates, κ_φ, bundle values, slabs, compressions with their size conditions, CP_φ |
| 5.4 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations, costs, gates, κ_φ, bundle values, slabs, compressions with their size conditions, CP_φ |
| 6.1 | NoPatchRuleByDiagonalizationPartVII 9.2 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 6.1 | NoPatchRuleByDiagonalizationPartVII 12.1 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 6.2 | NoPatchRuleByDiagonalization §1.1 | open head 665c444 | yes | readings, ω_φ, μ_φ, expansion; the two proofs that split by the reading are named there |
| 6.2 | NoPatchRuleByDiagonalization §3.2 | open head 665c444 | yes | local rules, smallness, partition functions, pieces, PR_φ with the clause named E here |
| 6.3 | NoPatchRuleByDiagonalization §1.1 | open head 665c444 | yes | readings, ω_φ, μ_φ, expansion; the two proofs that split by the reading are named there |
| 6.3 | NoPatchRuleByDiagonalization §3.2 | open head 665c444 | yes | local rules, smallness, partition functions, pieces, PR_φ with the clause named E here |
| 6.3 | NoPatchRuleByDiagonalizationPartII §3.3 | open head 43e69c7 | yes | windows with ports; substitution when neither has a terminal, OpenLift of the old and Disk of the new |
| 6.3 | NoPatchRuleByDiagonalizationPartVII 8.1 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 6.3 | NoPatchRuleByDiagonalizationPartVII 9.2 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 6.3 | NoPatchRuleByDiagonalizationPartVII 9.3 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 6.3 | NoPatchRuleByDiagonalizationPartVII 11.4 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 6.3 | NoPatchRuleByDiagonalizationPartVII 12.1 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 6.4 | NoPatchRuleByDiagonalizationPartVII 12.1 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 7.1 | NoPatchRuleByDiagonalization §4.1 | open head 665c444 | yes | (PC), (OL), (SR), (CS) as named statements |
| 7.1 | NoPatchRuleByDiagonalizationPartVII 11.1 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 7.1 | NoPatchRuleByDiagonalizationPartVII 11.2 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 7.1 | NoPatchRuleByDiagonalizationPartVII 12.3 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 7.1 | NoPatchRuleByDiagonalizationPartVII 13.1 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 7.1 | NoPatchRuleByDiagonalizationPartVII 13.2 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 7.2 | NoPatchRuleByDiagonalizationPartVII 9.3 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 7.2 | NoPatchRuleByDiagonalizationPartVII 12.2 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 7.3 | NoPatchRuleByDiagonalizationPartVII 9.3 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 7.4 | NoPatchRuleByDiagonalization §4.1 | open head 665c444 | yes | (PC), (OL), (SR), (CS) as named statements |
| 7.4 | NoPatchRuleByDiagonalizationPartVII 4.1 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 7.4 | NoPatchRuleByDiagonalizationPartVII 12.2 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 7.5 | NoPatchRuleByDiagonalization §3.2 | open head 665c444 | yes | local rules, smallness, partition functions, pieces, PR_φ with the clause named E here |
| 7.5 | NoPatchRuleByDiagonalizationPartVII 9.3 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 7.5 | NoPatchRuleByDiagonalizationPartVII 11.4 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 7.5 | NoPatchRuleByDiagonalizationPartVII 12.1 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 8.1 | NoPatchRuleByDiagonalization §1.2 | open head 665c444 | yes | nearness, err, (b)(i)–(iv) |
| 8.1 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations, costs, gates, κ_φ, bundle values, slabs, compressions with their size conditions, CP_φ |
| 9.1 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations, costs, gates, κ_φ, bundle values, slabs, compressions with their size conditions, CP_φ |
| 9.1 | NoPatchRuleByDiagonalization §4.1 | open head 665c444 | yes | (PC), (OL), (SR), (CS) as named statements |
| 9.1 | NoPatchRuleByDiagonalizationPartVII 7.1 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 9.1 | NoPatchRuleByDiagonalizationPartVII 11.2 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 9.1 | NoPatchRuleByDiagonalizationPartVII 11.3 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 9.1 | NoPatchRuleByDiagonalizationPartVII 11.4 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 9.1 | NoPatchRuleByDiagonalizationPartVII 13.1 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 9.1 | NoPatchRuleByDiagonalizationPartVII 13.2 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 9.2 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations, costs, gates, κ_φ, bundle values, slabs, compressions with their size conditions, CP_φ |
| 9.2 | NoPatchRuleByDiagonalization §4.1 | open head 665c444 | yes | (PC), (OL), (SR), (CS) as named statements |
| 9.2 | NoPatchRuleByDiagonalizationPartVII 11.1 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 9.2 | NoPatchRuleByDiagonalizationPartVII 11.2 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 9.2 | NoPatchRuleByDiagonalizationPartVII 11.3 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 9.2 | NoPatchRuleByDiagonalizationPartVII 13.1 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 9.2 | NoPatchRuleByDiagonalizationPartVII 13.2 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 9.3 | NoPatchRuleByDiagonalization §4.1 | open head 665c444 | yes | (PC), (OL), (SR), (CS) as named statements |
| 9.3 | NoPatchRuleByDiagonalizationPartVII 4.1 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 9.4 | NoPatchRuleByDiagonalization §1.2 | open head 665c444 | yes | nearness, err, (b)(i)–(iv) |
| 9.4 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations, costs, gates, κ_φ, bundle values, slabs, compressions with their size conditions, CP_φ |
| 9.4 | NoPatchRuleByDiagonalization §4.1 | open head 665c444 | yes | (PC), (OL), (SR), (CS) as named statements |
| 9.4 | NoPatchRuleByDiagonalizationPartVII 4.3 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 9.4 | NoPatchRuleByDiagonalizationPartVII 13.1 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 10.1 | NoPatchRuleByDiagonalization §1.3 | open head 665c444 | yes | scales, B(i), N, D; 10^5000 ≤ f < T and T^f < 2^T |
| 10.2 | NoPatchRuleByDiagonalization §1.3 | open head 665c444 | yes | scales, B(i), N, D; 10^5000 ≤ f < T and T^f < 2^T |
| 11.1 | NoPatchRuleByDiagonalization §1.2 | open head 665c444 | yes | nearness, err, (b)(i)–(iv) |
| 11.1 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations, costs, gates, κ_φ, bundle values, slabs, compressions with their size conditions, CP_φ |
| 11.3 | NoPatchRuleByDiagonalization §1.2 | open head 665c444 | yes | nearness, err, (b)(i)–(iv) |
| 11.3 | NoPatchRuleByDiagonalization §4.1 | open head 665c444 | yes | (PC), (OL), (SR), (CS) as named statements |
| 11.3 | NoPatchRuleByDiagonalizationPartVII 3.1 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 11.4 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations, costs, gates, κ_φ, bundle values, slabs, compressions with their size conditions, CP_φ |
| 11.4 | NoPatchRuleByDiagonalizationPartVII 3.1 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 11.4 | NoPatchRuleByDiagonalizationPartVII 3.3 | no roadmap of this name on main or at an open head | not verified | a board design not readable in this checkout; bare form, settled in the last repair (see For the human reviewers) |
| 11.5 | NoPatchRuleByDiagonalization §2.1 | open head 665c444 | yes | flows, disks, open lifts, panels with b terminals (terminals at distinct vertices) |
| 11.5 | NoPatchRuleByDiagonalization §4.1 | open head 665c444 | yes | (PC), (OL), (SR), (CS) as named statements |
| 12.1 | NoPatchRuleByDiagonalization §1.3 | open head 665c444 | yes | scales, B(i), N, D; 10^5000 ≤ f < T and T^f < 2^T |
| 13.1 | NoPatchRuleByDiagonalization §3.2 | open head 665c444 | yes | local rules, smallness, partition functions, pieces, PR_φ with the clause named E here |
| 13.1 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations, costs, gates, κ_φ, bundle values, slabs, compressions with their size conditions, CP_φ |
| 13.1 | NoPatchRuleByDiagonalization §4.1 | open head 665c444 | yes | (PC), (OL), (SR), (CS) as named statements |
| 13.1 | NoPatchRuleByDiagonalization §4.3 | open head 665c444 | yes | (I2_φ): given the four classes, PR_φ implies CP_φ; route assigned to this part |
| 13.2 | NoPatchRuleByDiagonalization §3.2 | open head 665c444 | yes | local rules, smallness, partition functions, pieces, PR_φ with the clause named E here |
| 13.2 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations, costs, gates, κ_φ, bundle values, slabs, compressions with their size conditions, CP_φ |
| 13.2 | NoPatchRuleByDiagonalization §4.1 | open head 665c444 | yes | (PC), (OL), (SR), (CS) as named statements |

Prose citations outside the needs lines, each opened at the head named: NoPatchRuleByDiagonalization §§5.1(b) and 5.2 (exist; the conditional failure and the failure in every reading) and §4.3(b) (states how the class-free inputs follow); PlanarPricesInPositiveCharacteristic §2.2(a), (b), (d), (e) (the four classes, with the constant 1025^(32768a)·(8a + 1) in (e)) and §2.4 (c_m) (the implication modulo m); NoPatchRuleByDiagonalizationPartII §3.2(b) and §4.3 (the classes (OL) and (SR)); ArithmeticTensorPricesPartII §8.1(c) (the implication in the dyadic reading). All state what the README says of them. The planned NoPatchRuleByDiagonalizationPartIII §§2.4, 3.4, 7.4 are named for comparison only and could not be opened (see Not verifiable).

## The automatic checks

Dependency check:

    depcheck: 83 roadmaps, 328 edges, 0 problem(s)

No UPWARD and no CYCLE line.

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalization (#7807 at 665c444); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7)
    sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The second result is reached only because the citations of NoPatchRuleByDiagonalizationPartVII are written without the section sign, a form from which no edge is read; see the first bullet for the human reviewers.

## Verified sound

- Declarations read: 92 of 92 (every line of `Suggested.lean`); 7 theorems and 85 definitions and structures. Each compared with its README statement and, for the restated objects, with the base roadmap's file and with the library at the locator (Well, Ready, overhead, reset, Clip, the hypotheses of the clipping theorem, Params, Plan, plan, Slab, Compression, HasCompression, PatchRule, CanExpand, Piece, Proj, Refines, Deck.full, Knit, Env.sock, match_env).
- Targets read: 44 of 44 sections, every line of the README, with every route followed step by step (the table above).
- Locators verified: 211 declaration names on 44 Locator lines, each found as a declaration in the file named, in ten files of OAI26lib read at commit 25d68c0 (GrammarReset, Clip, GrammarExpand, GrammarStep, GrammarSpec, GrammarSocket, GrammarProject, PatchSpec, PatchLocal, GrammarKnit). No locator in the README or the Lean file uses a line number.
- Checks tested: 47 of 47, as above.
- Sibling citations checked: 64 needs-line citations of three open roadmaps (12 distinct sections), all found and all stating what is used; 58 needs-line citations of NoPatchRuleByDiagonalizationPartVII not checkable; nine prose citations checked.
- Ownership: searched by object (environment sockets, cut decks, the reset deck, the extended gate, the clipping predicate, and the names `reset`, `Clip`, `overhead`, `compression_input`, `plan_eventually`) in the roadmaps on main and at the 85 open heads listed: no second owner. The pinned Mathlib and Tau Ceti have none of the objects (the only hit for the names is an unrelated Aesop identifier in Mathlib).
- Supplier addition: one record, environment sockets, stated in this roadmap as 0.1 because its supplier is still a pull request, with the sentence saying where it belongs (NoPatchRuleByDiagonalization, Layer 3, beside §3.3); no unit file, no gap, no "must provide". The statement is true (table above) and is stated nowhere else.
- Policy: no pull-request number, date or process word in the README or the docstrings; `theorem` only; every section has a Locator line and a needs line; no machine path; the pull request changes only the package's folder.
- Filed text: 13 sections compared (with the scope paragraph, the statements taken from Part VII and the conventions); departures: none.

Source independence: 9 passages compared with 1 source (the headers of GrammarReset, Clip, GrammarExpand and GrammarStep and the docstrings of Well, Ready, overhead, Params and Clip against the intros of Layers 2, 4, 6 and 9, 1.1–1.3, 5.1 and 4.1), none shared beyond four consecutive words; largest share OAI26lib, 44 of 44 locators; contents compared with OAI26lib (its four files and their fourteen headed parts): independent — Layers 1, 5, 6 and 7 each join two parts, Layer 1 takes the head and the tail of one file, Layers 0 and 13 have no part of their own, and the order 4 → 5 → 6 → 7 → 8 → 9, 7 → 10 → 11 and 10 → 12 → 13 is forced by the needs lines of 5.4, 6.1, 7.3, 8.1, 9.1, 10.1, 11.1, 12.1 and 13.1.

Research link: 13.1 is the input (I2_φ) of the diagonal argument of NoPatchRuleByDiagonalization; its conclusion, the failure of the patch rule, is used by the formal library of OpenAI (2026) for its statements on divisor classes of surfaces over finite fields and on Ш and rank over function fields. Rests on the README Summary and OAI26lib (GrammarStep).

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): every headline is a declaration of the OpenAI mathematics collection (github.com/openai/math, unrefereed, read at commit 25d68c0), which meets the tests of published mathematics, personal mathematics (author OpenAI, not the pull request's) and importance. Field: mathematics (combinatorics of port maps), verified from the statements.

## Not verifiable

- The 58 needs-line citations of NoPatchRuleByDiagonalizationPartVII (sections 1.1, 2.1, 2.2, 2.4, 3.1–3.3, 4.1–4.3, 5.1, 5.2, 7.1, 8.1, 8.2, 9.1–9.3, 11.1–11.4, 12.1–12.3, 13.1, 13.2) and what the routes take from them (the recoding bounds 16·#records and 8·#{heat 0}, the count (m + 2)^(n + #I), the unique-lift criterion, the bound ρ·Σk ≤ #c given (SR), the boundary count, the bijection of choices). That roadmap is a design on the board, not on main and not an open pull request, and its text is not among the files given to this pass. The routes here were checked on the assumption that those sections state what the filed text of this roadmap lists as (G1)–(G10) and §5(a)–(b); under that reading every use is covered.
- The planned NoPatchRuleByDiagonalizationPartIII §§2.4, 3.4 and 7.4, named in the comparison of 13.1 and the Check of 12.1: same reason. The constant read there was verified at PlanarPricesInPositiveCharacteristic §2.2(e) instead.
- The counts of random instances in the Checks of 4.2, 4.3, 4.4 and 5.4 (2,072; 2,940; 2,000; 20,000) are the author's samples; the statements were re-tested on samples of my own, not the counts.
- Elaboration was not run in this pass (it runs no Lean); the comparison of each declaration with its README statement was made by reading the file, where every theorem carries its hypotheses as explicit binders.

## Source issues

- none

## For the human reviewers

- NoPatchRuleByDiagonalizationPartVII, cited 58 times on needs lines (README lines 95–824), is neither on main, an open pull request, nor in the merge order; the last repair recorded this as not actionable. The port needs that roadmap first.
- Licence: `Suggested.lean` restates declarations of github.com/openai/math (Apache-2.0; folder lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal) under the same names and field lists: `Clip`, `overhead`, `reset`, `Slab`, `Params`, `PatchRule`.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "87e56e494e696ac807e064a4d99730b58c51dc41", "job": "RT-NoPatchRuleByDiagonalizationPartVIII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
