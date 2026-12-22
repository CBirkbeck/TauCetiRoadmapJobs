<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43085#issuecomment-7969101249 -->
Red team round 1 pass b (claude) of 87e56e4

Verdict: accepted

**Source independence:** 9 passages compared with 1 source (the headers of D/GrammarReset.lean, D/Clip.lean, D/GrammarExpand.lean and D/GrammarStep.lean and the docstrings of Well, overhead, Clip, Plan and Cost, against the openings of Layers 2, 4, 5, 6 and 9 and 1.1, 1.3, 4.1, 10.1 and the route of 12.1); the longest shared runs are four words (the title of Layer 4; "of the exponent window" in the opening of Layer 6, see N06); largest share OAI26lib, 44 of 44 locators; contents compared with the section headings of those four files: independent (Layer 0 comes from a fifth file, Layer 1 joins the opening of D/GrammarReset.lean with its last section, Layers 6 and 7 each join two headings of D/GrammarExpand.lean, and the Needs lines force the order except for the places of Layers 4, 8, 10 and 12).

**Research link:** 13.1 is the step from the patch rule to compression in the diagonal argument of the OpenAI Math Release formal library (OpenAI, 2026), whose final statement feeds, as the README says, that collection's statements on divisor classes of surfaces over finite fields and on Ш over function fields. Rests on the README's Summary and on OAI26lib (D/GrammarStep.lean, read).

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and of personal mathematics for OAI26lib (openai/math at commit 25d68c0, unrefereed Lean, read here: 13.1 is PatchImpliesCompression.stepFlavor). Field: mathematics. The library's author is not the pull request's author. Fit: the input (I2_φ) of NoPatchRuleByDiagonalization §4.3.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. Every statement of the 44 sections was recomputed on its boundary cases, every Lean declaration was compared with the section it restates and with the supplier that defines its object, and the cited declarations of the formal library were opened in seven of its files. Three small corrections and six format notes follow; none blocks. One matter of sequencing is for the human reviewers: the supplier NoPatchRuleByDiagonalizationPartVII is still a board design that has not been accepted.

Source independence: 9 passages compared with 1 source (the headers of D/GrammarReset.lean, D/Clip.lean, D/GrammarExpand.lean and D/GrammarStep.lean and the docstrings of Well, overhead, Clip, Plan and Cost, against the openings of Layers 2, 4, 5, 6 and 9 and 1.1, 1.3, 4.1, 10.1 and the route of 12.1); the longest shared runs are four words (the title of Layer 4; "of the exponent window" in the opening of Layer 6, see N06); largest share OAI26lib, 44 of 44 locators; contents compared with the section headings of those four files: independent (Layer 0 comes from a fifth file, Layer 1 joins the opening of D/GrammarReset.lean with its last section, Layers 6 and 7 each join two headings of D/GrammarExpand.lean, and the Needs lines force the order except for the places of Layers 4, 8, 10 and 12).

Research link: 13.1 is the step from the patch rule to compression in the diagonal argument of the OpenAI Math Release formal library (OpenAI, 2026), whose final statement feeds, as the README says, that collection's statements on divisor classes of surfaces over finite fields and on Ш over function fields. Rests on the README's Summary and on OAI26lib (D/GrammarStep.lean, read).

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and of personal mathematics for OAI26lib (openai/math at commit 25d68c0, unrefereed Lean, read here: 13.1 is PatchImpliesCompression.stepFlavor). Field: mathematics. The library's author is not the pull request's author. Fit: the input (I2_φ) of NoPatchRuleByDiagonalization §4.3.

## C01 — The environment-socket theorem of the Lean file holds by unfolding its two sides, so as an acceptance test it asks for nothing

A reader of `Suggested.lean` takes each of its seven theorems for a headline, and `realises_envSocket_iff` (line 640) is not one. With `PortMap.Realises`, `envSocket` and `PortMap.env` unfolded, the left side at the dart (v, i) with partner (v′, i′) reads ((c_(v′), i′), E_(v′)(i′)) = (E_v(i), (c_v, i)); its first component is the right side at (v, i), and its second is the right side at (v′, i′), whose partner is (v, i). So one direction is a projection and the other a rewriting by the involution. The library's own proof is of that size (OAI26lib, D/GrammarSocket.lean, Map.match_env: ten lines, two `congrArg` and one `simp`), and the README says the same in its route for 0.1. The repair: delete `realises_envSocket_iff` and `envSocket` from `Suggested.lean`, with their bullet in the module docstring and the words "and environment sockets 0.1" in the "Formal statements" paragraph of the Conventions (line 27) and the sentence "Lean: …" of 0.1 (line 41). The README keeps 0.1 as a target, with its two Checks.

## C02 — The Summary calls DivisorClassesOnSurfacesOverFiniteFields a planned roadmap, and it is now an open roadmap

The first sentence of the Summary (line 3) says "the planned roadmap DivisorClassesOnSurfacesOverFiniteFields is to make". That roadmap is now a new roadmap in an open pull request of the content repository, and the merge order lists it before this one, so a reader who looks for a plan that does not exist yet finds a text. The sentence was true when the base roadmap wrote it and is out of date here. The repair: "the two statements of DivisorClassesOnSurfacesOverFiniteFields", without "planned" and "is to make". The other three roadmaps the sentence names exist under those names (ZerosOfEllipticLFunctions and RankAndOrderOfVanishing as open roadmaps, TateShafarevichFiniteness on main).

## C03 — The Check of 12.1 rests on PlanarPricesInPositiveCharacteristic §2.2(e), which the Needs line of 12.1 does not list

The Check "The threshold is genuine" (line 869) takes the separator constant 1025^(32768s)·(8s + 1) from PlanarPricesInPositiveCharacteristic §2.2(e), a section the tools can read, yet the Needs line of 12.1 (line 860) and the Dependencies paragraph of Layer 12 (line 877) name only 1.3, 5.1, 6.2, 10.1, NoPatchRuleByDiagonalization §1.3 and Mathlib. An implementer of 12.1 does not need the constant, so the statement stands; a reader who checks the Check does. The filed text has this need ("Part III §10 (the constant, for the remark)", §12 of board issue 40846). The repair: add "PlanarPricesInPositiveCharacteristic §2.2 (the Check only)" to both lines. I recomputed the Check: at s = 12a the constant is 1025^(393216a)·(96a + 1), and at a = 2 its logarithm is 786432·log 1025 + log 193 = 7865427.45 + 7.59 = 7865435.04.

## N01 — The Summary lists four headline theorems and the Lean file states a fifth, the plan at large scales (12.1), with the seventeen definitions that only it uses (`Params.q` to `Params.Plan`). Would the Summary name 12.1 among the headlines, or the file leave it to the README as it leaves 10.2?

## N02 — `compression_input` is `compression_every_t` at t ≥ 100 (the README says so in 13.2), so the file tests one theorem twice. Both are kept without harm: 13.1 is the filed headline and 13.2 the stronger form.

## N03 — 1.5(iii) is stated for kits with heat, and 9.3 and 11.4 apply it to the projection of a full kit onto a deck. "For kits with heat or decks U_i and U′_i", as 1.4 words it, would cover the use.

## N04 — The API bullets of 1.1 and 1.2 and the opening of 1.3 point forward (to 1.5(i), 5.1, 6.3 and 2.2(v)), and in 1.2 the width bits(w) is used before 5.1 defines it, with K ≥ 1 there and any K here. They are commentary and no statement uses them; "as 6.3 will use" would mark them as such.

## N05 — The Check "Where the classes enter" of 13.1 (line 900) says that (CS) enters in 13.1 only; 13.2 takes it too, in the same way. "In 13.1 and 13.2 only" is the true sentence.

## N06 — The opening sentence of Layer 6 (line 460) runs through the same three clauses, in the same order, as the first two bullets of the header of D/GrammarExpand.lean (cooling by one degree at a terminal or at positive heat, the patch rule otherwise, heat at the extremes of the exponent window), with runs of three and four words in common. The mathematics has these three cases, so this is no copy; a sentence that starts from the bounds the layer proves would be further from the source.

## Verified sound

Counts: 92 declarations read (7 theorems, 85 definitions and structures) and each elaborated type compared with its README statement; 44 targets read; 44 locator lines read against seven files of the library opened at commit 25d68c0 (D/GrammarStep.lean, D/GrammarReset.lean, D/Clip.lean, D/GrammarExpand.lean, D/GrammarSocket.lean, D/GrammarSpec.lean, D/PatchSpec.lean), every declaration they name in those files found there, and the statements of Well, Ready, overhead, reset, Clip, Clip.lower, Clip.high_bound, expands_prod, Params and its constants, GateOK, gate, tariff, accept_sum, allowance, AltBounds, Correct, catalog, buffer, Step.fiber, Step.bounds, Step.budgeted, Step.near, Plan, Stage, advance, compress, plan, stepFlavor and Map.match_env compared with the sections that cite them, with no difference; 47 Checks tested, 40 recomputed and 7 whose counts of random or toy instances, or whose degrees, I could not rerun (below); 122 citations of other roadmaps on Needs lines checked, 64 against open heads and 58 against the board design of NoPatchRuleByDiagonalizationPartVII.

Headline theorems, from the Summary: the compression input (13.1, stated as `compression_input`, with 13.2 as `compression_every_t`); one round (9.3 and 9.4, not statable: the module docstring names it and the carriers it lacks, descriptors, alternatives and the expanded deck of a catalog); clipping (4.4 as `clip_expands`, with 4.3 as `clip_dyadic`); the reset (2.3 as `reset`). No statable headline is absent and none is stated through a stand-in. No definition has `sorry` in its body; there is no `set_option`, no `lemma`, no `#eval`; the seven imports exist at the pin.

The hypothesis PR_φ of 13.1 is false by NoPatchRuleByDiagonalization §5.2, which is the end of the argument 13.1 belongs to: 13.1 is a step of a proof by contradiction, and the Summary says so. It is not vacuous as a target, since the refutation of PR_φ passes through it; the reset, clipping and the plan have hypotheses that hold.

Policy: the pull request changes only this folder (README.md, Suggested.lean, additions.json, metadata.toml and two reports). The one planned supplier statement, environment sockets, is stated here as 0.1 with the sentence saying where it belongs (NoPatchRuleByDiagonalization Layer 3, a roadmap that is still a pull request), and its record names this roadmap as supplier with no unit file, as the rule for a supplier not on main asks. No `gap:` token and no "must provide" line. No duplication: no roadmap on main or open states environment sockets, the clipping theorem, the reset or the plan (searched by object).

Dependency check, as run:

    depcheck: 83 roadmaps, 328 edges, 0 problem(s)

Section check, as run (pull-request numbers written without the sign):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalization (7807 at 665c444); PlanarPricesInPositiveCharacteristic (7654 at 031ad26); NoPatchRuleByDiagonalizationPartII (7944 at 43e69c7)
    sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Neither check reads the 58 citations of NoPatchRuleByDiagonalizationPartVII, which stand without the section sign. That was finding F01 of the package review, marked not actionable in this package by the repair; I read the reason (the supplier is a board design not yet accepted, the signed form is unresolved, and restating some thirty sections here would plan that roadmap twice) and it holds, so I do not raise it again. It is the first bullet for the human reviewers.

Filed text: 13 sections compared (§§1–13 of board issue 40846, with the paragraph on Part VII and the conventions); departures: none. The filed statements are carried in Layers 1–13 under the filed numbering (the "Numbering" paragraph of the Conventions gives the map); every status "T1" is carried as "Route detail: in full"; the filed citations follow the texts to their present numbers (Part I §11 to NoPatchRuleByDiagonalization §4.3, PlanarPricesInPositiveCharacteristic §1(b)(c_m) to its §2.4, Part II §§3(d) and 5(c) to its §§3.2(b) and 4.3, Part III §§3(c), 5 and 10 to §§2.4, 3.4 and 7.4 of its design). Beyond the filed text: Layer 0, 13.2 and the Checks, each recomputed below. The counts of the computed Checks differ from the filed ones (2,072, 2,940 and 5,184 against 5,353, 4,000 and 1,296): they report other runs, and no statement depends on them.

### Declarations

Context: the file has no `variable` that carries a hypothesis; the only section variables are the objects themselves (`s : Scale`, `G : PortMap V`, `U : Kit b Δ`, `L : Deck b Δ`, `Γ : CostGate Δ`, `S : Slab b`, `P : Params`, and `{R κ V : Type*}` in the section on sockets), and every finiteness hypothesis stands in the declaration's own signature. No elaborated type lost a binder.

| declaration | compared with | values and result |
| --- | --- | --- |
| `Reading` | NoPatchRuleByDiagonalization §1.1 and its Lean file | same text; ω(−1) = 1/2 dyadic, 0 modulo 2; μ = 2 in both |
| `Reading.weight` | NoPatchRuleByDiagonalization §1.1 and its Lean file | same text; ω(−1) = 1/2 dyadic, 0 modulo 2; μ = 2 in both |
| `Reading.modulus` | NoPatchRuleByDiagonalization §1.1 and its Lean file | same text; ω(−1) = 1/2 dyadic, 0 modulo 2; μ = 2 in both |
| `Reading.Expands` | NoPatchRuleByDiagonalization §1.1 and its Lean file | same text; ω(−1) = 1/2 dyadic, 0 modulo 2; μ = 2 in both |
| `Reading.Near` | NoPatchRuleByDiagonalization §1.2 | same; err(1) = 1/2 |
| `err` | NoPatchRuleByDiagonalization §1.2 | same; err(1) = 1/2 |
| `Scale` | NoPatchRuleByDiagonalization §1.3 | same fields; B(0) = 1, N = 2^(B(10⁶)), D = N² |
| `Scale.B` | NoPatchRuleByDiagonalization §1.3 | same fields; B(0) = 1, N = 2^(B(10⁶)), D = N² |
| `Scale.N` | NoPatchRuleByDiagonalization §1.3 | same fields; B(0) = 1, N = 2^(B(10⁶)), D = N² |
| `Scale.D` | NoPatchRuleByDiagonalization §1.3 | same fields; B(0) = 1, N = 2^(B(10⁶)), D = N² |
| `PortMap` | NoPatchRuleByDiagonalization Layer 2, §2.1 and its Lean file | same bodies (compared mechanically; one bound name differs in Connected); one vertex, four stubs: only flow exposed on ((v, 0)) is 0, so a disk |
| `wedge` | NoPatchRuleByDiagonalization Layer 2, §2.1 and its Lean file | same bodies (compared mechanically; one bound name differs in Connected); one vertex, four stubs: only flow exposed on ((v, 0)) is 0, so a disk |
| `area` | NoPatchRuleByDiagonalization Layer 2, §2.1 and its Lean file | same bodies (compared mechanically; one bound name differs in Connected); one vertex, four stubs: only flow exposed on ((v, 0)) is 0, so a disk |
| `totalArea` | NoPatchRuleByDiagonalization Layer 2, §2.1 and its Lean file | same bodies (compared mechanically; one bound name differs in Connected); one vertex, four stubs: only flow exposed on ((v, 0)) is 0, so a disk |
| `PortMap.Connected` | NoPatchRuleByDiagonalization Layer 2, §2.1 and its Lean file | same bodies (compared mechanically; one bound name differs in Connected); one vertex, four stubs: only flow exposed on ((v, 0)) is 0, so a disk |
| `PortMap.IsFlow` | NoPatchRuleByDiagonalization Layer 2, §2.1 and its Lean file | same bodies (compared mechanically; one bound name differs in Connected); one vertex, four stubs: only flow exposed on ((v, 0)) is 0, so a disk |
| `PortMap.IsDisk` | NoPatchRuleByDiagonalization Layer 2, §2.1 and its Lean file | same bodies (compared mechanically; one bound name differs in Connected); one vertex, four stubs: only flow exposed on ((v, 0)) is 0, so a disk |
| `PortMap.LiftsOpenly` | NoPatchRuleByDiagonalization §2.1 | lists of the length of b with sum 0; each i < b at exactly one vertex, its port 0 a stub |
| `PortMap.IsPanel` | NoPatchRuleByDiagonalization §2.1 | lists of the length of b with sum 0; each i < b at exactly one vertex, its port 0 a stub |
| `PortMap.LimitedBy` | PlanarPricesInPositiveCharacteristic §2.2 | k forms on first coordinates; fibres connected inside the fibre; at most 200(#s + k) arcs |
| `PortMap.IsConnectedPartition` | PlanarPricesInPositiveCharacteristic §2.2 | k forms on first coordinates; fibres connected inside the fibre; at most 200(#s + k) arcs |
| `PortMap.SparseUpTo` | PlanarPricesInPositiveCharacteristic §2.2 | k forms on first coordinates; fibres connected inside the fibre; at most 200(#s + k) arcs |
| `PortMap.IsCut` | NoPatchRuleByDiagonalization §2.3 | four clauses as there; a·c(κ) ≤ #V + K·k |
| `PortMap.env` | PlanarPricesInPositiveCharacteristic §2.2 | label and port of the partner; a stub records itself |
| `PortMap.Passes` | PlanarPricesInPositiveCharacteristic §2.2 | label and port of the partner; a stub records itself |
| `IsRootMark` | PlanarPricesInPositiveCharacteristic §2.2 | label and port of the partner; a stub records itself |
| `PanelCertificate` | PlanarPricesInPositiveCharacteristic §2.2(d) | (M + b + 2)^1000 letters; three clauses; M = 0 has no letter |
| `SeparatorScheme` | PlanarPricesInPositiveCharacteristic §2.2(e) | unique labelling on injective names; keys a cut; K = 0 and M ≥ 1: no scheme |
| `OpenLiftClass` | NoPatchRuleByDiagonalization §4.1 | (OL), (SR), (PC) with b ≥ 1, (CS) with K ≥ 1 and (M + 2)^σ |
| `SparseMinorClass` | NoPatchRuleByDiagonalization §4.1 | (OL), (SR), (PC) with b ≥ 1, (CS) with K ≥ 1 and (M + 2)^σ |
| `PanelCertClass` | NoPatchRuleByDiagonalization §4.1 | (OL), (SR), (PC) with b ≥ 1, (CS) with K ≥ 1 and (M + 2)^σ |
| `SeparatorClass` | NoPatchRuleByDiagonalization §4.1 | (OL), (SR), (PC) with b ≥ 1, (CS) with K ≥ 1 and (M + 2)^σ |
| `LocalRule` | NoPatchRuleByDiagonalization §3.2 and its Lean file | same bodies (compared mechanically) |
| `LocalRule.Small` | NoPatchRuleByDiagonalization §3.2 and its Lean file | same bodies (compared mechanically) |
| `PortMap.partitionFunction` | NoPatchRuleByDiagonalization §3.2 and its Lean file | same bodies (compared mechanically) |
| `Piece` | NoPatchRuleByDiagonalization §3.2 and its Lean file | same bodies (compared mechanically) |
| `Piece.value` | NoPatchRuleByDiagonalization §3.2 and its Lean file | same bodies (compared mechanically) |
| `PatchRule` | NoPatchRuleByDiagonalization §3.2 and its Lean file | same bodies (compared mechanically) |
| `sockets` | NoPatchRuleByDiagonalization §3.3 and its Lean file | same text |
| `Balanced` | NoPatchRuleByDiagonalization §3.3 and its Lean file | same text |
| `PortMap.Realises` | NoPatchRuleByDiagonalization §3.3 and its Lean file | same text |
| `Assembles` | NoPatchRuleByDiagonalization §§3.3 and 3.4 | nonempty V, at most one root; exactly one root and bits x_i |
| `IsConfiguration` | NoPatchRuleByDiagonalization §§3.3 and 3.4 | nonempty V, at most one root; exactly one root and bits x_i |
| `Kit` | NoPatchRuleByDiagonalization §§3.3 and 3.4 | a kit with heat, the assembly condition apart |
| `Kit.Assembles` | NoPatchRuleByDiagonalization §§3.3 and 3.4 | a kit with heat, the assembly condition apart |
| `Kit.IsConfig` | NoPatchRuleByDiagonalization §§3.3 and 3.4 | a kit with heat, the assembly condition apart |
| `Kit.cost` | NoPatchRuleByDiagonalization §§3.3 and 3.4 | a kit with heat, the assembly condition apart |
| `Kit.weightOf` | NoPatchRuleByDiagonalization §§3.3 and 3.4 | a kit with heat, the assembly condition apart |
| `Kit.Refines` | design of NoPatchRuleByDiagonalizationPartVII §§2.1 and 3.1 | keeps terminal, bit, charge, heat, weight; compatible; one preimage for each configuration |
| `Deck` | NoPatchRuleByDiagonalization §3.3 | socket ((k, h), (k′, h′)) from the socket (k, k′) and the message (h, h′) |
| `Deck.Assembles` | NoPatchRuleByDiagonalization §3.3 | socket ((k, h), (k′, h′)) from the socket (k, k′) and the message (h, h′) |
| `Deck.IsStructConfig` | NoPatchRuleByDiagonalization §3.3 | socket ((k, h), (k′, h′)) from the socket (k, k′) and the message (h, h′) |
| `Deck.fullKit` | NoPatchRuleByDiagonalization §3.3 | socket ((k, h), (k′, h′)) from the socket (k, k′) and the message (h, h′) |
| `CutDeck` | design of NoPatchRuleByDiagonalizationPartVII §9.1 | peer of the first key is the part; guarantee on realised structural configurations |
| `CostGate` | NoPatchRuleByDiagonalization §3.4 | c(δ) + g(δ)·j ≤ l(δ); κ = ω(j + c(τ)) or 0 |
| `CostGate.Accepts` | NoPatchRuleByDiagonalization §3.4 | c(δ) + g(δ)·j ≤ l(δ); κ = ω(j + c(τ)) or 0 |
| `CostGate.coeff` | NoPatchRuleByDiagonalization §3.4 | c(δ) + g(δ)·j ≤ l(δ); κ = ω(j + c(τ)) or 0 |
| `bundleValue` | NoPatchRuleByDiagonalization §3.4 | c(δ) + g(δ)·j ≤ l(δ); κ = ω(j + c(τ)) or 0 |
| `Slab` | NoPatchRuleByDiagonalization §3.4 | matching at every dart, stubs included; bits at the terminals |
| `Slab.value` | NoPatchRuleByDiagonalization §3.4 | matching at every dart, stubs included; bits at the terminals |
| `Slab.Within` | NoPatchRuleByDiagonalization §3.4 | matching at every dart, stubs included; bits at the terminals |
| `HasCompression` | NoPatchRuleByDiagonalization §3.4 | #Δ ≤ B(1), 2^(B(t+100)) records and keys, charges ≤ 2^(B(1)), err(N·B(z)·B(1)), exponent in [−D, 0]; t ≥ 100 |
| `CompressionProperty` | NoPatchRuleByDiagonalization §3.4 | #Δ ≤ B(1), 2^(B(t+100)) records and keys, charges ≤ 2^(B(1)), err(N·B(z)·B(1)), exponent in [−D, 0]; t ≥ 100 |
| `envSocket` | README 0.1 | ((c, i), E(i)); iff recomputed at a dart and its partner (C01) |
| `realises_envSocket_iff` | README 0.1 | ((c, i), E(i)); iff recomputed at a dart and its partner (C01) |
| `Kit.Well` | README 1.1 | four clauses; heats 0, 1, 1, 1 at w = 1 pass |
| `CutDeck.Ready` | README 1.2 | seven clauses, as D/GrammarReset.lean Ready |
| `overhead` | README 1.3 | (1, 0, 0, 0, 0) ↦ 2^5018 + 2; K = 0 ↦ 1 |
| `reset` | README 2.3 | carries Assembles, 1 ≤ b, w ≥ 4, b ≤ A, the scheme, the overhead bound; conclusion has Assembles, Ready, Refines |
| `Clip` | README 4.1 | empty I: −LwN ≤ d ≤ 0; natural products cast to ℤ, no truncated subtraction |
| `clip_dyadic` | README 4.3 and 4.4 | B, w ≥ 1, 8B(C + 2) ≤ L, d ≤ 0, #I ≤ N, three bounds by 2^(Cw); sum over all tuples with the indicator of Clip |
| `clip_expands` | README 4.3 and 4.4 | B, w ≥ 1, 8B(C + 2) ≤ L, d ≤ 0, #I ≤ N, three bounds by 2^(Cw); sum over all tuples with the indicator of Clip |
| `Params` | README 5.1 | (2, 1, 0) ↦ 16, 1536, 3072, 2000, 28004, 688275456, 4228764401664 |
| `Params.q` | README 5.1 | (2, 1, 0) ↦ 16, 1536, 3072, 2000, 28004, 688275456, 4228764401664 |
| `Params.beta` | README 5.1 | (2, 1, 0) ↦ 16, 1536, 3072, 2000, 28004, 688275456, 4228764401664 |
| `Params.gamma` | README 5.1 | (2, 1, 0) ↦ 16, 1536, 3072, 2000, 28004, 688275456, 4228764401664 |
| `Params.F` | README 5.1 | (2, 1, 0) ↦ 16, 1536, 3072, 2000, 28004, 688275456, 4228764401664 |
| `Params.C` | README 5.1 | (2, 1, 0) ↦ 16, 1536, 3072, 2000, 28004, 688275456, 4228764401664 |
| `Params.lam` | README 5.1 | (2, 1, 0) ↦ 16, 1536, 3072, 2000, 28004, 688275456, 4228764401664 |
| `Params.eta` | README 5.1 | (2, 1, 0) ↦ 16, 1536, 3072, 2000, 28004, 688275456, 4228764401664 |
| `Params.depth` | README 5.1 | (2, 1, 0) ↦ 16, 1536, 3072, 2000, 28004, 688275456, 4228764401664 |
| `ExpansionClause` | README 6.2 | the innermost clause of PatchRule, same body |
| `Params.buffer` | README 7.3 | K·q^K + γ + (η + M)·2w |
| `Scale.area` | README 10.1 | width(T) = B(t + 13); quota(T) = N·B(z)·B(1); T − r truncated, as T ∸ r |
| `Scale.width` | README 10.1 | width(T) = B(t + 13); quota(T) = N·B(z)·B(1); T − r truncated, as T ∸ r |
| `dim` | README 10.1 | width(T) = B(t + 13); quota(T) = N·B(z)·B(1); T − r truncated, as T ∸ r |
| `Params.cap` | README 10.1 | width(T) = B(t + 13); quota(T) = N·B(z)·B(1); T − r truncated, as T ∸ r |
| `Params.quota` | README 10.1 | width(T) = B(t + 13); quota(T) = N·B(z)·B(1); T − r truncated, as T ∸ r |
| `Params.Plan` | README 10.1 | eleven conjuncts in the order (1)–(11); (8) at 2·W for W ≥ B(t + 1) |
| `plan_eventually` | README 12.1 | a = 2^(p+1), E eventually; each of (1)–(11) holds for large T |
| `compression_input` | README 13.1 and 13.2 | four classes and PR_φ; 13.1 is 13.2 at t ≥ 100 |
| `compression_every_t` | README 13.1 and 13.2 | four classes and PR_φ; 13.1 is 13.2 at t ≥ 100 |

### The computations

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.1 (iff) | a dart (v, i) with partner (v′, i′); a stub; one vertex with 0, 1 paired | left side ((c_(v′), i′), E_(v′)(i′)) = (E_v(i), (c_v, i)); at a stub E_v(i) = (c_v, i); four distinct sockets in the Check | true | C01 |
| 0.1, second Check | keys without ports | sockets (λ, λ) at all four ports; the map pairing 0 and 1 realises them and records (λ, 1) at 0 | the Check holds | none |
| 1.1, 1.2 | heats 0, 1, 1, 1 at w = 1; K = 0 | 1 ≤ 2, 4 ≤ 4; (#records + 2)^0 = 1 | definitions; Checks hold | none |
| 1.3 | (1, 0, 0, 0, 0); K = 0 | ℓ = 2^1002, overhead 2^5018 + 2; 1 | true | none |
| 1.4 | I empty; q = 0 | volume 0, bill 0, exponent j; mass_0 of a record of heat 1 is 0 | Checks hold | none |
| 1.5 (i)–(vi) | h = K; q = 1; N = 0; the deck of the Check of (iv) | 2^((K+1)w); #m ≤ mass; (2^w)^(N + #I) ≤ 2^(2wN) as #I ≤ Σb ≤ N; one tuple at N = 0; socket ((2, 0), (2, 1)) has no reverse, weight 0, volume_1 = 1; 8·2^((K+1)w) = 2^((K+1)w + 3) | true | N03 |
| 2.1 | w = 4, K = 0; w = 3 | 16·2^((K+1)w) = 2^((K+1)w + 4) ≤ 2^((K+1)·2w) needs (K + 1)w ≥ 4; 8·2^w ≤ 2^(2w) needs w ≥ 3 | true | none |
| 2.2 (i)–(v), 2.3 | two copies of the root tile on two stub vertices; V empty; K = 0 with A ≥ 1 | both realised, not connected, names equal; empty map not a panel for b ≥ 1; no separator scheme of block size 0 on a one-vertex map; labels ≤ (b + 1)·2(K + 1)(2Z + 1)^#Δ·(A + b + 2)^1000·(A + 2)^σ ≤ ℓ as b ≤ A; tiles ≤ ℓ·(4ℓ)^4 | true; Lean `reset` agrees | none |
| 3.1 | one vertex, two states; message (0, 1) at a stub | S(0) = 1, S(1) = −1; socket not its own reverse, S(1) = 0; A·2^u records of heat 0, 2^w ≤ 2^((h+1)w) | true | none |
| 3.2 | j = 1; I empty; q = 0 | gate rejects, value 0 against 2·ΠS; ω(j) on both sides for j ≤ 0; masses 0⁰ = 1, volume Σ#V_i ≤ (Σb_i)·A | true | none |
| 4.2 | I = {1}, all parameters 1, d = 0, e = −5; the tail | Clip holds and d + e = −5 < −2; [2BLw ≤ e]·2BLw ≤ e + Lw in both cases, sum ≤ 2LwN | true | none |
| 4.3 | d < −LwN; N = 0; B = 2, C = 2, L = 2, x = 3/2 | 2^(d + CwN) < 2^(−CwN) as L ≥ 2C; low part ≤ 2^(2Cw − 4B(C+2)w) ≤ 2^(−2B(C+2)w); group ≤ 2^(−N(Cw + 4w − 1)) ≤ 2^(−CwN − N); 2^N groups; distance of 3/2 to 2ℤ is 1/2 > 1/4 | true; Lean `clip_dyadic` agrees | none |
| 4.4 | modulo m at d = 0 and d < 0; x = (4, 5) modulo 3 | Lw ≥ 16 so no factor is low and every tuple is kept; ω(d) = 0 on both sides; 20 − 2 = 18 | true; Lean `clip_expands` agrees | none |
| 5.1 | (2, 1, 0); (1, 1, 0) | ρ = 24, q = 16, β = 1536, γ = 3072, F = 2000, C = 28004, λ = 688275456, η = 4228764401664; q = 8, β = 384, γ = 768 | true | none |
| 5.2, 5.3, 5.4 | N = 0 at neg; slope +1 at c(τ) = −3, j = −4; the witness at j = 1; w = 0, N = 1 | ex ≥ 0; accepts with ex = −7; conditions −2 ≤ 0, 2 ≤ 5, 2 ≤ 10λ, 0 ≤ 5, −3 ≤ 0 and exponent −3; limit 1 > S = 0 | true | none |
| 6.2 | modulo m, W ≥ 1, M = 0 | (−λ′ + M)W < 0 < η′W | Check holds; same body as PatchRule | none |
| 6.3 (i) | h = 0 and h ≥ 1; terms ≥ 1; a positive heat; five cold records, one port, a = 1 | (h + 1)w ≤ 2000((h ∸ 1) + 1)w; q·q^(h∸1) ≤ q^h + q; qK = 4a(K + 1)K; q ≤ mass_q(d); 20 > 17 | true | none |
| 6.3 (ii) | low = high = 0; heat K; w = 0 | e > −λw ≥ (−λ + M)·2w as λ ≥ 2M; 4a·3k = ρk; 4a·12K·q^K = β; one piece of exponent 0 and heat K | true | none |
| 6.4, 7.1–7.5 | h = 0; K = 1 | 6 + 2000 ≤ 4096; descriptors ≤ 2^w, alternatives ≤ 2^(4w), vertices ≤ 12K ≤ w; charges ≤ (K + 1)Z at exp; 12KF·2w ≤ C·2w, C − 12KF = 2F + 4 | true | none |
| 8.1 | (2, 1, 0) | (B, C, L, w) = (γ, C, λ, 2w) meets 8γ(C + 2) ≤ λ; 2F + 4 = 4004 ≤ 28004 | true | none |
| 8.2 | sum of the hypotheses | γ·Σlow ≤ N and γ·Σhigh ≤ N with η = 2γλ; 4a·Σm′ ≤ 3N + N | true | none |
| 9.1–9.4 | I empty; a = 1; the error budget | κ_Γ(j, 0) against κ_(Γ⁺)(j, 0): difference 2^j < 2^(−λ·2w·N) ≤ 2^(−2N); N ≤ N′; 4·2wN − 2wN = 6wN ≥ 2N | true | none |
| 10.1 | K = 1, t = 0 at T = 8, 9; the unfolded forms | 412.7 > 256 and 464.3 ≤ 512; 4096^T = B(12); depth = 4λ·N·B(p + z + t + 15); 604 = 624 − 20 and 333 = 351 − 18 cases | true | none |
| 10.2, 11.1–11.5 | r < T; the error step | quota(r) = a·quota(r + 1); 2^(−q) + 2^(−2q) ≤ 2^(−(q − 1)) ≤ 2^(−q/a) for a ≥ 2, q ≥ 2; #Δ + 4 ≤ dim(r + 1); (K, 4096w, (K + 2)·cap, 12·area) is the next quadruple | true | none |
| 12.1 | each of (1)–(11) for large T; the threshold | (3): pT + B(t) ≤ (pT + 1)·B(t) ≤ B(t + 1); (5): ≤ B(t + 14); (6): 4λ·B(p + z + t + 15) ≤ 2^(B(1)) ≤ N; (9): 1 + 4T ≤ T² from T = 5; log K = 7865435.04 at a = 2 | true; Lean `plan_eventually` agrees | C03 |
| 13.1, 13.2 | t < 100; M from PR_φ at K | λ ≥ 2M + 1 > 2M and η ≥ λ; no step uses t ≥ 100 (the library discards it, OAI26lib line 712); B(0) = 1 | true; Lean agrees | N02 |

### Citations of other roadmaps on the Needs lines

All 44 sections are new, so every Needs line is listed. The Dependencies paragraphs repeat the same citations.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | NoPatchRuleByDiagonalization §3.3 | open head 665c444 | yes | sockets, realisation, (a)(ii), kits with heat, decks, full kits |
| 0.1 | PlanarPricesInPositiveCharacteristic §2.2 | open head 031ad26 | yes | environments, tests, limited and sparse maps, (d), (e) |
| 1.1 | NoPatchRuleByDiagonalization §3.3 | open head 665c444 | yes | sockets, realisation, (a)(ii), kits with heat, decks, full kits |
| 1.1 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations, gates, κ_φ, bundle values, slabs, compressions, CP_φ |
| 1.2 | NoPatchRuleByDiagonalization §3.2 | open head 665c444 | yes | local rules, smallness, partition functions, pieces, PR_φ |
| 1.2 | NoPatchRuleByDiagonalizationPartVII 9.1 | board design 795e3b0 (not accepted) | yes | cut decks, guarantee; cited without the section sign, so no edge is read |
| 1.4 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations, gates, κ_φ, bundle values, slabs, compressions, CP_φ |
| 1.4 | NoPatchRuleByDiagonalizationPartVII 1.1 | board design 795e3b0 (not accepted) | yes | unweighted kits, masses, realisations are panels; cited without the section sign, so no edge is read |
| 1.5 | NoPatchRuleByDiagonalization §3.3 | open head 665c444 | yes | sockets, realisation, (a)(ii), kits with heat, decks, full kits |
| 1.5 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations, gates, κ_φ, bundle values, slabs, compressions, CP_φ |
| 1.5 | NoPatchRuleByDiagonalizationPartVII 2.1 | board design 795e3b0 (not accepted) | yes | projections; cited without the section sign, so no edge is read |
| 1.5 | NoPatchRuleByDiagonalizationPartVII 2.2 | board design 795e3b0 (not accepted) | yes | (a)–(c): costs, masses, configurations through a projection; cited without the section sign, so no edge is read |
| 1.5 | NoPatchRuleByDiagonalizationPartVII 3.3 | board design 795e3b0 (not accepted) | yes | trimming, at most 8·#records keys; cited without the section sign, so no edge is read |
| 1.5 | NoPatchRuleByDiagonalizationPartVII 4.1 | board design 795e3b0 (not accepted) | yes | full kit projects to its deck; cited without the section sign, so no edge is read |
| 1.5 | NoPatchRuleByDiagonalizationPartVII 4.2 | board design 795e3b0 (not accepted) | yes | aggregate weights, (a); cited without the section sign, so no edge is read |
| 1.5 | NoPatchRuleByDiagonalizationPartVII 8.1 | board design 795e3b0 (not accepted) | yes | observations, additivity, (d) #m ≤ μ_q(m); cited without the section sign, so no edge is read |
| 1.5 | NoPatchRuleByDiagonalizationPartVII 8.2 | board design 795e3b0 (not accepted) | yes | (iii) count of families of multisets; cited without the section sign, so no edge is read |
| 2.1 | NoPatchRuleByDiagonalization §3.2 | open head 665c444 | yes | local rules, smallness, partition functions, pieces, PR_φ |
| 2.1 | NoPatchRuleByDiagonalization §3.3 | open head 665c444 | yes | sockets, realisation, (a)(ii), kits with heat, decks, full kits |
| 2.1 | NoPatchRuleByDiagonalization §4.1 | open head 665c444 | yes | (PC), (OL), (SR), (CS) as named statements |
| 2.1 | NoPatchRuleByDiagonalizationPartVII 3.2 | board design 795e3b0 (not accepted) | yes | matching patterns, recoding (a), (c); cited without the section sign, so no edge is read |
| 2.1 | NoPatchRuleByDiagonalizationPartVII 9.1 | board design 795e3b0 (not accepted) | yes | cut decks, guarantee; cited without the section sign, so no edge is read |
| 2.1 | PlanarPricesInPositiveCharacteristic §2.2 | open head 031ad26 | yes | environments, tests, limited and sparse maps, (d), (e) |
| 2.2 | NoPatchRuleByDiagonalization §2.1 | open head 665c444 | yes | flows, disks, open lifts, panels with b terminals |
| 2.2 | NoPatchRuleByDiagonalization §2.3 | open head 665c444 | yes | cuts of shrink a and block size K for names |
| 2.2 | NoPatchRuleByDiagonalization §3.3 | open head 665c444 | yes | sockets, realisation, (a)(ii), kits with heat, decks, full kits |
| 2.2 | NoPatchRuleByDiagonalizationPartVII 1.1 | board design 795e3b0 (not accepted) | yes | unweighted kits, masses, realisations are panels; cited without the section sign, so no edge is read |
| 2.2 | NoPatchRuleByDiagonalizationPartVII 2.1 | board design 795e3b0 (not accepted) | yes | projections; cited without the section sign, so no edge is read |
| 2.2 | NoPatchRuleByDiagonalizationPartVII 2.4 | board design 795e3b0 (not accepted) | yes | unique-lift criterion; cited without the section sign, so no edge is read |
| 2.2 | NoPatchRuleByDiagonalizationPartVII 3.1 | board design 795e3b0 (not accepted) | yes | refinements keep bundle values; cited without the section sign, so no edge is read |
| 2.2 | NoPatchRuleByDiagonalizationPartVII 3.2 | board design 795e3b0 (not accepted) | yes | matching patterns, recoding (a), (c); cited without the section sign, so no edge is read |
| 2.2 | NoPatchRuleByDiagonalizationPartVII 9.1 | board design 795e3b0 (not accepted) | yes | cut decks, guarantee; cited without the section sign, so no edge is read |
| 2.2 | PlanarPricesInPositiveCharacteristic §2.2 | open head 031ad26 | yes | environments, tests, limited and sparse maps, (d), (e) |
| 2.3 | NoPatchRuleByDiagonalization §4.1 | open head 665c444 | yes | (PC), (OL), (SR), (CS) as named statements |
| 3.1 | NoPatchRuleByDiagonalization §2.1 | open head 665c444 | yes | flows, disks, open lifts, panels with b terminals |
| 3.1 | NoPatchRuleByDiagonalization §3.2 | open head 665c444 | yes | local rules, smallness, partition functions, pieces, PR_φ |
| 3.1 | NoPatchRuleByDiagonalization §3.3 | open head 665c444 | yes | sockets, realisation, (a)(ii), kits with heat, decks, full kits |
| 3.1 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations, gates, κ_φ, bundle values, slabs, compressions, CP_φ |
| 3.1 | NoPatchRuleByDiagonalizationPartVII 1.1 | board design 795e3b0 (not accepted) | yes | unweighted kits, masses, realisations are panels; cited without the section sign, so no edge is read |
| 3.1 | NoPatchRuleByDiagonalizationPartVII 5.1 | board design 795e3b0 (not accepted) | yes | transfer along equal multisets; cited without the section sign, so no edge is read |
| 3.1 | NoPatchRuleByDiagonalizationPartVII 5.2 | board design 795e3b0 (not accepted) | yes | counting a socket; cited without the section sign, so no edge is read |
| 3.2 | NoPatchRuleByDiagonalization §1.1 | open head 665c444 | yes | readings, ω_φ, μ_φ, expansion |
| 3.2 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations, gates, κ_φ, bundle values, slabs, compressions, CP_φ |
| 4.3 | NoPatchRuleByDiagonalization §1.2 | open head 665c444 | yes | nearness, err, calculus (b)(i)–(iv) |
| 4.4 | NoPatchRuleByDiagonalization §1.1 | open head 665c444 | yes | readings, ω_φ, μ_φ, expansion |
| 4.4 | NoPatchRuleByDiagonalization §1.2 | open head 665c444 | yes | nearness, err, calculus (b)(i)–(iv) |
| 5.2 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations, gates, κ_φ, bundle values, slabs, compressions, CP_φ |
| 5.3 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations, gates, κ_φ, bundle values, slabs, compressions, CP_φ |
| 5.4 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations, gates, κ_φ, bundle values, slabs, compressions, CP_φ |
| 6.1 | NoPatchRuleByDiagonalizationPartVII 9.2 | board design 795e3b0 (not accepted) | yes | layouts, descriptors, open lift along ports; cited without the section sign, so no edge is read |
| 6.1 | NoPatchRuleByDiagonalizationPartVII 12.1 | board design 795e3b0 (not accepted) | yes | alternatives, catalogs; cited without the section sign, so no edge is read |
| 6.2 | NoPatchRuleByDiagonalization §1.1 | open head 665c444 | yes | readings, ω_φ, μ_φ, expansion |
| 6.2 | NoPatchRuleByDiagonalization §3.2 | open head 665c444 | yes | local rules, smallness, partition functions, pieces, PR_φ |
| 6.3 | NoPatchRuleByDiagonalization §1.1 | open head 665c444 | yes | readings, ω_φ, μ_φ, expansion |
| 6.3 | NoPatchRuleByDiagonalization §3.2 | open head 665c444 | yes | local rules, smallness, partition functions, pieces, PR_φ |
| 6.3 | NoPatchRuleByDiagonalizationPartII §3.3 | open head 43e69c7 | yes | windows with ports, substitution (a) |
| 6.3 | NoPatchRuleByDiagonalizationPartVII 8.1 | board design 795e3b0 (not accepted) | yes | observations, additivity, (d) #m ≤ μ_q(m); cited without the section sign, so no edge is read |
| 6.3 | NoPatchRuleByDiagonalizationPartVII 9.2 | board design 795e3b0 (not accepted) | yes | layouts, descriptors, open lift along ports; cited without the section sign, so no edge is read |
| 6.3 | NoPatchRuleByDiagonalizationPartVII 9.3 | board design 795e3b0 (not accepted) | yes | bounds for descriptors; cited without the section sign, so no edge is read |
| 6.3 | NoPatchRuleByDiagonalizationPartVII 11.4 | board design 795e3b0 (not accepted) | yes | factorised weight, boundary count; cited without the section sign, so no edge is read |
| 6.3 | NoPatchRuleByDiagonalizationPartVII 12.1 | board design 795e3b0 (not accepted) | yes | alternatives, catalogs; cited without the section sign, so no edge is read |
| 6.4 | NoPatchRuleByDiagonalizationPartVII 12.1 | board design 795e3b0 (not accepted) | yes | alternatives, catalogs; cited without the section sign, so no edge is read |
| 7.1 | NoPatchRuleByDiagonalization §4.1 | open head 665c444 | yes | (PC), (OL), (SR), (CS) as named statements |
| 7.1 | NoPatchRuleByDiagonalizationPartVII 11.1 | board design 795e3b0 (not accepted) | yes | exhibits, (a) given (OL); cited without the section sign, so no edge is read |
| 7.1 | NoPatchRuleByDiagonalizationPartVII 11.2 | board design 795e3b0 (not accepted) | yes | (c) sums over an exhibit; cited without the section sign, so no edge is read |
| 7.1 | NoPatchRuleByDiagonalizationPartVII 12.3 | board design 795e3b0 (not accepted) | yes | the expanded deck is a deck; cited without the section sign, so no edge is read |
| 7.1 | NoPatchRuleByDiagonalizationPartVII 13.1 | board design 795e3b0 (not accepted) | yes | bijection of choices; cited without the section sign, so no edge is read |
| 7.1 | NoPatchRuleByDiagonalizationPartVII 13.2 | board design 795e3b0 (not accepted) | yes | accounting of sizes, masses, costs, weights; cited without the section sign, so no edge is read |
| 7.2 | NoPatchRuleByDiagonalizationPartVII 9.3 | board design 795e3b0 (not accepted) | yes | bounds for descriptors; cited without the section sign, so no edge is read |
| 7.2 | NoPatchRuleByDiagonalizationPartVII 12.2 | board design 795e3b0 (not accepted) | yes | expanded deck, charges; cited without the section sign, so no edge is read |
| 7.3 | NoPatchRuleByDiagonalizationPartVII 9.3 | board design 795e3b0 (not accepted) | yes | bounds for descriptors; cited without the section sign, so no edge is read |
| 7.4 | NoPatchRuleByDiagonalization §4.1 | open head 665c444 | yes | (PC), (OL), (SR), (CS) as named statements |
| 7.4 | NoPatchRuleByDiagonalizationPartVII 4.1 | board design 795e3b0 (not accepted) | yes | full kit projects to its deck; cited without the section sign, so no edge is read |
| 7.4 | NoPatchRuleByDiagonalizationPartVII 12.2 | board design 795e3b0 (not accepted) | yes | expanded deck, charges; cited without the section sign, so no edge is read |
| 7.5 | NoPatchRuleByDiagonalization §3.2 | open head 665c444 | yes | local rules, smallness, partition functions, pieces, PR_φ |
| 7.5 | NoPatchRuleByDiagonalizationPartVII 9.3 | board design 795e3b0 (not accepted) | yes | bounds for descriptors; cited without the section sign, so no edge is read |
| 7.5 | NoPatchRuleByDiagonalizationPartVII 11.4 | board design 795e3b0 (not accepted) | yes | factorised weight, boundary count; cited without the section sign, so no edge is read |
| 7.5 | NoPatchRuleByDiagonalizationPartVII 12.1 | board design 795e3b0 (not accepted) | yes | alternatives, catalogs; cited without the section sign, so no edge is read |
| 8.1 | NoPatchRuleByDiagonalization §1.2 | open head 665c444 | yes | nearness, err, calculus (b)(i)–(iv) |
| 8.1 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations, gates, κ_φ, bundle values, slabs, compressions, CP_φ |
| 9.1 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations, gates, κ_φ, bundle values, slabs, compressions, CP_φ |
| 9.1 | NoPatchRuleByDiagonalization §4.1 | open head 665c444 | yes | (PC), (OL), (SR), (CS) as named statements |
| 9.1 | NoPatchRuleByDiagonalizationPartVII 7.1 | board design 795e3b0 (not accepted) | yes | boundaries of a width and their number; cited without the section sign, so no edge is read |
| 9.1 | NoPatchRuleByDiagonalizationPartVII 11.2 | board design 795e3b0 (not accepted) | yes | (c) sums over an exhibit; cited without the section sign, so no edge is read |
| 9.1 | NoPatchRuleByDiagonalizationPartVII 11.3 | board design 795e3b0 (not accepted) | yes | (a) a·Σk ≤ #c given (SR); cited without the section sign, so no edge is read |
| 9.1 | NoPatchRuleByDiagonalizationPartVII 11.4 | board design 795e3b0 (not accepted) | yes | factorised weight, boundary count; cited without the section sign, so no edge is read |
| 9.1 | NoPatchRuleByDiagonalizationPartVII 13.1 | board design 795e3b0 (not accepted) | yes | bijection of choices; cited without the section sign, so no edge is read |
| 9.1 | NoPatchRuleByDiagonalizationPartVII 13.2 | board design 795e3b0 (not accepted) | yes | accounting of sizes, masses, costs, weights; cited without the section sign, so no edge is read |
| 9.2 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations, gates, κ_φ, bundle values, slabs, compressions, CP_φ |
| 9.2 | NoPatchRuleByDiagonalization §4.1 | open head 665c444 | yes | (PC), (OL), (SR), (CS) as named statements |
| 9.2 | NoPatchRuleByDiagonalizationPartVII 11.1 | board design 795e3b0 (not accepted) | yes | exhibits, (a) given (OL); cited without the section sign, so no edge is read |
| 9.2 | NoPatchRuleByDiagonalizationPartVII 11.2 | board design 795e3b0 (not accepted) | yes | (c) sums over an exhibit; cited without the section sign, so no edge is read |
| 9.2 | NoPatchRuleByDiagonalizationPartVII 11.3 | board design 795e3b0 (not accepted) | yes | (a) a·Σk ≤ #c given (SR); cited without the section sign, so no edge is read |
| 9.2 | NoPatchRuleByDiagonalizationPartVII 13.1 | board design 795e3b0 (not accepted) | yes | bijection of choices; cited without the section sign, so no edge is read |
| 9.2 | NoPatchRuleByDiagonalizationPartVII 13.2 | board design 795e3b0 (not accepted) | yes | accounting of sizes, masses, costs, weights; cited without the section sign, so no edge is read |
| 9.3 | NoPatchRuleByDiagonalization §4.1 | open head 665c444 | yes | (PC), (OL), (SR), (CS) as named statements |
| 9.3 | NoPatchRuleByDiagonalizationPartVII 4.1 | board design 795e3b0 (not accepted) | yes | full kit projects to its deck; cited without the section sign, so no edge is read |
| 9.4 | NoPatchRuleByDiagonalization §1.2 | open head 665c444 | yes | nearness, err, calculus (b)(i)–(iv) |
| 9.4 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations, gates, κ_φ, bundle values, slabs, compressions, CP_φ |
| 9.4 | NoPatchRuleByDiagonalization §4.1 | open head 665c444 | yes | (PC), (OL), (SR), (CS) as named statements |
| 9.4 | NoPatchRuleByDiagonalizationPartVII 4.3 | board design 795e3b0 (not accepted) | yes | bundle values regrouped, (b); cited without the section sign, so no edge is read |
| 9.4 | NoPatchRuleByDiagonalizationPartVII 13.1 | board design 795e3b0 (not accepted) | yes | bijection of choices; cited without the section sign, so no edge is read |
| 10.1 | NoPatchRuleByDiagonalization §1.3 | open head 665c444 | yes | scales: 10^5000 ≤ f < T, T^f < 2^T, B, N, D |
| 10.2 | NoPatchRuleByDiagonalization §1.3 | open head 665c444 | yes | scales: 10^5000 ≤ f < T, T^f < 2^T, B, N, D |
| 11.1 | NoPatchRuleByDiagonalization §1.2 | open head 665c444 | yes | nearness, err, calculus (b)(i)–(iv) |
| 11.1 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations, gates, κ_φ, bundle values, slabs, compressions, CP_φ |
| 11.3 | NoPatchRuleByDiagonalization §1.2 | open head 665c444 | yes | nearness, err, calculus (b)(i)–(iv) |
| 11.3 | NoPatchRuleByDiagonalization §4.1 | open head 665c444 | yes | (PC), (OL), (SR), (CS) as named statements |
| 11.3 | NoPatchRuleByDiagonalizationPartVII 3.1 | board design 795e3b0 (not accepted) | yes | refinements keep bundle values; cited without the section sign, so no edge is read |
| 11.4 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations, gates, κ_φ, bundle values, slabs, compressions, CP_φ |
| 11.4 | NoPatchRuleByDiagonalizationPartVII 3.1 | board design 795e3b0 (not accepted) | yes | refinements keep bundle values; cited without the section sign, so no edge is read |
| 11.4 | NoPatchRuleByDiagonalizationPartVII 3.3 | board design 795e3b0 (not accepted) | yes | trimming, at most 8·#records keys; cited without the section sign, so no edge is read |
| 11.5 | NoPatchRuleByDiagonalization §2.1 | open head 665c444 | yes | flows, disks, open lifts, panels with b terminals |
| 11.5 | NoPatchRuleByDiagonalization §4.1 | open head 665c444 | yes | (PC), (OL), (SR), (CS) as named statements |
| 12.1 | NoPatchRuleByDiagonalization §1.3 | open head 665c444 | yes | scales: 10^5000 ≤ f < T, T^f < 2^T, B, N, D |
| 13.1 | NoPatchRuleByDiagonalization §3.2 | open head 665c444 | yes | local rules, smallness, partition functions, pieces, PR_φ |
| 13.1 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations, gates, κ_φ, bundle values, slabs, compressions, CP_φ |
| 13.1 | NoPatchRuleByDiagonalization §4.1 | open head 665c444 | yes | (PC), (OL), (SR), (CS) as named statements |
| 13.1 | NoPatchRuleByDiagonalization §4.3 | open head 665c444 | yes | (I2_φ), with its route assigned to this part |
| 13.2 | NoPatchRuleByDiagonalization §3.2 | open head 665c444 | yes | local rules, smallness, partition functions, pieces, PR_φ |
| 13.2 | NoPatchRuleByDiagonalization §3.4 | open head 665c444 | yes | configurations, gates, κ_φ, bundle values, slabs, compressions, CP_φ |
| 13.2 | NoPatchRuleByDiagonalization §4.1 | open head 665c444 | yes | (PC), (OL), (SR), (CS) as named statements |

## Not verifiable

- The counts of the computed Checks (2,072 instances in 4.2; 2,940 in 4.3; 2,000 in 4.4; 20,000 in 5.4; 1,029 in 6.3; 5,184 in 10.1): the ranges are stated and the statements they test are proved above, but the runs are not in the package. The three counts of the second Check of 10.1 are derivable and I derived them (604, 333; the 72 cases I did not).
- The degrees of the Check of 12.1 (23, 23, 47, 101, 15): they depend on how the products are bracketed; with my bracketing the quantity of (6) has degree 13 or 15 and each stays far below 1000, which is all the route uses.
- The two consumer sentences on the planned Parts IX and X (Downstream consumers): those roadmaps are board targets without a text I could read.
- D/GrammarProject.lean, D/PatchLocal.lean and the final statement NoPatch.lean were not opened; their five declarations are named in the locators of 7.5, 9.4 and 13.1 as comparisons, and the statements they support were recomputed.
- No Lean was run in this pass; the elaborated types are those the worker produced for the file at this head, which the last repair did not change.

## Source issues

- none

## For the human reviewers

- **Sequencing.** README.md cites 27 sections of NoPatchRuleByDiagonalizationPartVII, 116 times, without the section sign. That roadmap is a board design, not yet accepted; all 27 exist in it at 795e3b0. The dependency check reads no edge to it.
- **Licence.** `Suggested.lean` follows declarations of openai/math (Apache-2.0, folder Diagonal): `clip_expands` has the binder names of expands_prod (Clip.lean), `Params.Plan` the eleven fields of Params.Plan (GrammarStep.lean), `reset` the hypotheses of reset (GrammarReset.lean).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "87e56e494e696ac807e064a4d99730b58c51dc41", "job": "RT-NoPatchRuleByDiagonalizationPartVIII~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
