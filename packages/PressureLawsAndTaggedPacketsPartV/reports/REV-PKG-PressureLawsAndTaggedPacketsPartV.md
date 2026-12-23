<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44112#issuecomment-8006043220 -->
Review (claude) of b221683

Verdict: needs_changes

**Source independence:** 8 passages compared with 3 sources (the aligned-entropy paragraph, the ultrapower paragraph and Definitions 3.113–3.115 of OAI26RHE; the docstrings of Game and Stage in OAI26lib; Tao's proof of (16) against the route of the addition), none shared beyond six consecutive words that the mathematics forces; largest share OAI26lib, about 260 declaration names in 9 Locators paragraphs against 14 mentions of OAI26RHE and 1 of Tao10; contents compared with the manuscript's 3.4.26.1 and 3.6.3–3.6.16 and with the library's folders: Layer 2 ↔ 3.6.3, Layer 3 ↔ 3.6.6–3.6.8, Layer 4 ↔ 3.6.4, 3.6.5, 3.6.14–3.6.16, not in the source's order, and the order of Layers 2, 3, 4 is forced by the needs of 2.4, 3.6, 3.7 and 4.9: independent.

**Research link:** the roadmap states the gate step of OpenAI's 2026 preprint on the Riemann hypothesis for elliptic curves over ℚ (its 3.6.3–3.6.8) as its Lean library has it; the deck inequality of Layer 1 is the flow counterpart of the entropy form of Ruzsa's triangle inequality in Tao (2010). README motivation, OAI26RHE, OAI26lib and Tao10 as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the three headlines and all central notions are carried by the OpenAI mathematics collection (github.com/openai/math, preprint and Lean library, unrefereed), which meets the tests of published mathematics, personal mathematics and importance and fit. Field: mathematics (number theory). No author of a cited source matches the package's author.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The citations of PressureLawsAndTaggedPacketsPartIII, PressureLawsAndTaggedPacketsPartIV and ArithmeticTensorProductFormulaPartX on the `*Needs:*` lines carry no section sign, so the merge order built from those lines loses the three supplier edges.

   A scheduler or a reader of the dependency graph sees this roadmap as resting on PressureLawsAndTaggedPackets alone, and two of the unsigned ids are read as this roadmap's own sections: `PressureLawsAndTaggedPacketsPartIV 1.1` in the needs of 1.2 (this roadmap has a section 1.1) and `PressureLawsAndTaggedPacketsPartIII 3.7` in the needs of 4.9 (this roadmap has a section 3.7). The places are the `*Needs:*` lines of 1.2, 2.3, 4.8 and 4.9 (lines 116, 175, 350, 383) and the Dependencies paragraphs of Layers 1, 2 and 4 (lines 138, 253, 399).

   How I know: I ran the dependency check on the README as it stands and on a copy in which only those seven lines were changed to the signed form. As it stands the check reads 95 roadmaps and 407 edges; with the signs it reads 97 roadmaps and 415 edges. The eight edges and two roadmaps that appear are exactly the supplier edges to the three board texts. The routes, the Conventions, the Scope and the supplier contracts of the same README already write these citations with the sign.

   The smallest change: write `PressureLawsAndTaggedPacketsPartIV §1.1`, `ArithmeticTensorProductFormulaPartX §4.3`, `PressureLawsAndTaggedPacketsPartIII §4.10` and `PressureLawsAndTaggedPacketsPartIII §§3.7 and 4.10` on those seven lines. With the signs the section check reports each of the five citations as unresolved, because those three roadmaps are accepted designs on the board and not yet roadmap pull requests. That report is then true: the package cannot be ported before its three suppliers are. The order of submission is for the board to settle (see the last section); the unsigned form hides the dependency and does not remove it.

**Summary.** The mathematics of the package stands: every statement I computed or compared with the library, the manuscript and the suppliers is true, `Suggested.lean` elaborates with no message, and the supplier addition elaborates and is not already stated anywhere. One finding blocks: the citations of the three suppliers that are still board texts are written without a section sign on the `*Needs:*` lines and in the Dependencies paragraphs, and in that form the dependency reading loses all three supplier edges. There are four small corrections and five format notes, none blocking.

## C01 — The sentence on the imports of the library files is false for two files the README itself names.

In "Comparison with the manuscript" (line 412) the README says that the library files restated or located in this roadmap import directly only Mathlib, files of the same folder and one lemma file on tensor products. The Locators of 4.9 locate `lean/OAI/NumberTheory/EllipticRank/Ambient/Fees.lean`, which imports directly two files of the EllipticRank folder, the file defining the prime-count statements (`RankCircuits/Analytic/PNT.lean`) and `RankCircuits/Analytic/Zeta/PNT.lean` (OAI26lib, the import lines at the head of Fees.lean). MNP.lean, named two sentences later, imports a file of the ExtendedRiemannHypothesis folder directly. A reader who takes the sentence at its word concludes that nothing located here touches the prime count.

The filed text (board issue 40909, §9, "Manuscript and differences") limits the sentence to the files of RankCircuits and adds that Fees.lean, located for the application of the gate step, imports files of EllipticRank and of RankCircuits. Restoring that clause, and excepting MNP.lean, makes the sentence true. No statement of the roadmap depends on it: the closures of Transmission.lean and Realize/Console.lean, which carry the proof of 4.9(b), are as the README says in every file I could read.

## C02 — Three roadmaps the README speaks of in the present tense have no text yet.

The README says that the split and ground moves "are stated in PressureLawsAndTaggedPacketsPartX" (3.7(b), line 296), that PressureLawsAndTaggedPacketsPartX "states the claims of 3.6 and 3.7" and "proves DigitSupply, Layouts, Transmission and ConsoleSupply" (Downstream consumers, line 422; Scope, line 440), and lists what PressureLawsAndTaggedPacketsPartVII and PressureLawsAndTaggedPacketsPartVIII use (lines 419–420). On the board those three roadmaps are filed targets with a triage and no design, package or pull request, so a reader who follows the pointer finds no statement. The triage of PressureLawsAndTaggedPacketsPartX does take each of the seven moved claims by name, so the ownership is planned consistently.

It would be enough to say that these claims and proofs are outside this roadmap and left to PressureLawsAndTaggedPacketsPartX, without asserting that it states them, and to keep in the consumer list only what an existing text cites (PressureLawsAndTaggedPacketsPartVI, PressureLawsAndTaggedPacketsPartIX and PressureLawsAndTaggedPacketsPartXII check out at their heads).

## C03 — The sentence that the other parts cite this roadmap as §1–§9 is out of date.

The Numbering paragraph of the Conventions (line 21) says the other parts of the family cite the sections of this roadmap as §1–§9. At their present heads none does: PressureLawsAndTaggedPacketsPartIX cites 2.3, 2.3(e), 2.4, 2.4(a), 2.4(c), 4.8, 4.8(b) and 4.8(c); the design of PressureLawsAndTaggedPacketsPartVI cites §2.3, §2.4 and §4.8 with their clauses; PressureLawsAndTaggedPacketsPartXI and PressureLawsAndTaggedPacketsPartXII name this roadmap without a section. The table is still useful to a reader of the filed texts; the sentence would be true as "the filed texts of the family number these sections 1–9".

## C04 — Two additions to EntropyAndSourceCoding take the id 1.4.

Roadmap pull request 7099 adds to Layer 1 of EntropyAndSourceCoding a section 1.4, "The equality case of relabelling", from the package EntropyProfilesAndGaussianModels; this package adds a section 1.4, "Entropy of products of independent labels in groups". They are different statements. The second to merge renumbers its addition and its citations (here lines 118, 122, 442, 448 and 488, and the Tao10 note of the manifest).

## N01 — The last sentence of the bullet on imports in "Comparison with the manuscript" (line 412) does not parse: it names Sharp/Flowering.lean twice and ends in a clause with no main verb before "its import closure contains". Two sentences would do: Gates.lean reaches the prime-count file only through Flowering.lean; and through Flowering.lean and MNP.lean its closure contains one file of definitions of the ExtendedRiemannHypothesis folder.

## N02 — The manuscript's ultrapower, its micros and its two actions (compactification, splitting at a slope) are on p. 245; 2.4 and 2.5 cite them as "3.6.3, p. 244", the page where 3.6.3 begins. "pp. 244–245" finds them.

## N03 — PressureLawsAndTaggedPackets §1.4 defines the lifted projection for a cell, and 2.3(b) asks an action for a map for every subset of the momentum space. No law of an action involves a set that is not a cell, so any convention works; 3.6(a) could say which is meant.

## N04 — The unit added to EntropyAndSourceCoding cites Tao's paper, which that roadmap's References do not list, and its list of consumers has no line for this roadmap. The package format carries the unit alone; the port adds both lines.

## N05 — The routes of 1.1(c) and 1.2(g) use that push commutes with prod, `prod(push(x, k), push(y, k′)) = push(prod(x, y), k × k′)`. 1.1(b) states that retime commutes with push and prod but not this law; one clause there would close the route.

## Questions for the author

- Statement (ii) of the addition, `H(B·φ(Y)·φ(X)) + H(Y) ≤ H(B·φ(Y)) + H(Y·X)`, is to my knowledge the inequality attributed to Kaimanovich and Vershik (1983) in the abelian case with φ the identity. I opened no source for it, so I ask: would the unit name it? The unit derives it completely, so nothing depends on the answer.

## Supplier citations of the sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.7 | yes, open head | yes: flows, contexts as finite families of desks, Q, ent_c, reveals, Dom | |
| 1.2 | PressureLawsAndTaggedPackets §§1.6, 1.7, 1.8 | yes | yes: reads, tests, ≤, pull-backs; the flow laws (product, reindexing, ready, convexity, `ent ≤ rangeLog`) | |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, board design | yes: bounded, shifted, additive tests; clauses (a)–(f), growth bound in (d), triangular law with equality case in (e) | unsigned on the line: R01 |
| 2.3 | PressureLawsAndTaggedPackets §§1.1, 1.3 | yes | yes: scenes, frames, `site`, cells with `c ≠ 0` at a set containing 0; cut, intersection, unit, products, tandem laws | |
| 2.3 | ArithmeticTensorProductFormulaPartX §4.3 | yes, board design | yes: tripods datum on a set J with both clauses | R01 |
| 3.6 | PressureLawsAndTaggedPackets §§1.4, 1.5, 1.7, 1.9, 2.2 | yes | yes: `e^W` with the laws over `A_inf`, signal a ring map; forward, Carries reflexive and transitive; Dom; desks, liquid, `x_v`; each desk Sound at `x_v` under Probing | N03 |
| 3.7 | PressureLawsAndTaggedPackets §§1.5, 1.9, 2.3, 2.4 | yes | yes: `flankFee(n) = (1 + n₁/‖n‖)/2` and the flank clause with its vanishing on bounded cells where `⟨n, q⟩ ≥ c > 0`; Grading | |
| 4.8 | PressureLawsAndTaggedPackets §§1.4, 1.5, 2.9, 2.10 | yes | yes: Scale, Fit, Cube; designs, Good | |
| 4.8 | PressureLawsAndTaggedPacketsPartIII §4.10 | yes, board design | yes: layer structures at 2 with strictness; Local with `r ≥ 1` | R01 |
| 4.9 | PressureLawsAndTaggedPackets §§2.1, 2.5, 2.10 | yes | yes: the tag rule; Laws as the conjunction of four classes; Engines over Galois totally complex K with `κ : K → F` | |
| 4.9 | PressureLawsAndTaggedPacketsPartIII §§3.7, 4.10 | yes, board design | yes: PrismAPI with the clauses fine and local fractions; Local | R01 |
| addition 1.4 | EntropyAndSourceCoding §1.1 | yes, main | yes: relabelling, conditioning on more reduces entropy, conditional entropy as an average | |
| addition 1.4 | ProbabilisticAndMetricNumberTheory §§5.1a, 5.2 | yes, main | yes: the chain rule `labelEntropy_pair_eq_add`; nonnegativity of mutual information | |

Citations outside the needs lines, also resolved: PressureLawsAndTaggedPackets §§2.11 and 5.8 (Destruction; §5.8 proves it under WAPI from Laws, Harvest and Rebates through §§2.13, 3.8, 5.2, 5.4–5.7, as the Conventions say); RankAndOrderOfVanishing §4.1; PressureLawsAndTaggedPacketsPartIII §3.8; PressureLawsAndTaggedPacketsPartXI §3.8(a) (its Ruzsa inequality for combine is the first corollary of 1.2(e) with x, z, w the decks of (y, Y), (x, X), (z, Z) at start 0); SaturationAndQuantifierElimination §0.4; AlmostPeriodicityAndBohrSets §3.1; MetricUltraproductsOfNormedRings; ZerosOfEllipticLFunctions and TateShafarevichFiniteness by name.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 decks, both generators | constant signal on a context c; x with support {0, 1} over ℤ | `(∅ × c, const∘pr₁)` drops to `(∅, const)` and is a reindexing of `(c, const)`, so `mk(c, s, a) = point(a)`; `support(x + flip x) = {−1, 0, 1} ≠ {0}`; `prod(x, x)` 4 points, diagonal 2 | true | none |
| 1.2(a) rank well defined | drop a factor c′ | `Q_(c×c′)(t∘f∘pr₁ + 0∘pr₂) = Q_c(t∘f) + Q_c′(0) = Q_c(t∘f)` | true | none |
| 1.2(b) FullAt and StartsGE | r = d; y = point(0) | `(d − d)·ent = 0` on both laws; point(0) is FullAt at every d, and the second form of (c) gives `rank(x, t) ≤ w·ent(x)`, the StartsGE bound with r = d + w | consistent | none |
| 1.2(c) data processing | w = 0; x = 0; b = 0, φ = id; Shannon model | w = 0: all starts ≥ d and t bounded by d, both sides 0; x = 0: equality; b = 0, φ = id: `ent(y + x) ≤ ent(y) + ent(y + x) − ent(y)`; entropy form is statement (ii) below | true | none |
| 1.2(e) Ruzsa (headline) | x = 0; φ = 0, b = 0; z = x, w = flip x; S₃ Shannon analogue | x = 0: `ent(φz + b) ≤ ent(z) + ent(b)`; φ = 0, b = 0: `ent(x) ≤ ent(x + z)`, so δ ≥ 0, and x = 0 gives subadditivity, so δ ≤ ent: the Summary's "hence" holds; `ent(x + flip x) ≤ 2 ent(x + x) − ent(x)` | true | none |
| 1.2(g) joint deck | shear σ(s, t) = (s, t − φ(s)) on (X + U, φ(U) + V) | `(X + U, V − φ(X))` since `φ(X + U) = φ(X) + φ(U)`; with p = (A, B), x = C, φ = id it reads `e(C) + e(A + B) ≤ e(C + A) + e(B − C)`, the manuscript's inequality on p. 216 | true | none |
| 1.2(f) defect, excess, fusion | x = point(a); coordinates of `prod(x, x) + map(x, Δ)` | δ(point a) = 0; excess `ent(point(2a, 0)) − ent(point(a, a)) = 0`; coordinates x + x and x + flip x give `(ent + δ) + (ent + 2δ) − 2 ent = 3δ`; `(φ ⊕ ψ)(Δ(a)) = φ(a) − ψ(a)` | true | none |
| 2.3(f)(i)–(iii) | point action over a field, c = 1, −1, 0 | cut = id, 0; at c = 0 both halves miss 0 and the sum is 0 ≠ id; for equivalent n, m: `e_V e_U′ x = e_(V∩V′) e_U′ x = 0`, so `e_V x = e_U x`; `site(±h_G) = (±1, 0)` for every G | true | none |
| 2.3(f)(iv) tilts | l = (i, r, s), t ≠ 0 | `site(tilt_(−l)(t)) = (t, ray(i, s)) = site(−tilt_l(−t))`; `site(−tilt_l(t)) = (−t, ray(i, s))` differs; `(G, (t, x))` has sites `(±t, G(±x))` | true | none |
| 2.3(e) cap is a port; rates | point action, nonzero x; a ≤ b | under the ceiling (n, c) exactly for c ≥ 0, so rate 0 only; `cap(n, c) ⊆ cap(n, c′)` for c ≤ c′, so `Mark(l, b) ⊆ Mark(l, a)`; closure under admissible sums by uniqueness of Tot | true | none |
| 2.4(c) budget rules | c = 0; n = 3, a = 2, b = 0.9 and b = 1; empty family | `2/e = 0.735759 ≤ 1`; `e^1.1 = 3.004166 ≥ 3`, `3e^(−2) = 0.406006 ≤ e^(−0.9) = 0.406570`; 3 > e; `Win(0, ⊤)` by the first rule | true | none |
| 2.5 germ stage (headline) | principal ultrafilter; offsets of equal sign; t = ∅, {1, 2}; A = 0 | the set above `(t₀ ∪ {c}, ε₀)` misses `(t₀, ε₀)`; `cut_n(ε) + cut_(−n)(ε) = 2·id` in the point action, `cut_n(ε) + cut_(−n)(−ε) = id`; pieces id, 0, 0, 0 with sum id; ceiling: `cut_n(d) ∘ cut_n(e) = cut_n(e)` for nonzero `e ≤ d`; the zero algebra gives the zero stage | true | none |
| 3.6(a)(ii) injectivity | ℤ/2 for W(A_w); A_w = 0 | `(ℤ/2)^(n_K) → K ⊗ ℤ/2 = 0` not injective; W(A_w) a ℂ_p-module, torsion-free, trivially so for the zero ring | true | none |
| 3.6(a)(iii), (iv) tuner | x constant c; x = δ_a; d > 0 | `tune(c) = c·ε(signal 1) = c`; `signal(const c) = 1 ⊗ c ↦ c ⊗ 1`; `cut_h(−d)` kills `ε(signal δ_a)` by forwardness, `cut_(−h)(d) = id − cut_h(−d)` fixes it | true | none |
| 3.6(c) steps compose | station s of z, composite prev∘f | station `(w, f∘sym)` of y; first clause gives f∘sym frozen, second gives sym frozen; `e_x − e_z ≤ a + b`; `Step(x, x, id, 0)` | true | none |
| 3.7(a), (b) fee and compact move | t = 0, ±1, −10; g = 1; T > 0 | fee = 0.5, 0.853553, 0.146447, 0.002481; `fee(t) + fee(−t) = 1`; `fee(−T) = 1/(2√(T²+1)(√(T²+1)+T)) ≤ 1/T`; `#Pad(e) = 5`; `g + 2 ≤ 3g ≤ e^(31g)` | true | none |
| 3.7(d) one play | N = ∅; N ≠ ∅ | cost 0 with `Step(x, x, id, 0)`, base∘r = id, empty scope; `0.9·#N·c < #N·c` | true | none |
| 3.7(e) ConsoleSupply | library statement and proof | `Console.supply` stands under Angular and Grading; the library's ConsoleSupply assumes Laws; Laws contains both | true as stated | none |
| 4.8(b) digits over ℚ | H = 1, 2; w = 0; w = (k − 1) log 2, k = 34, 35 | κ₀ = 1.227947, D = 3.149042; κ₀ = 1.838200, D = 5.597494; at w = 0 the sum is `e^(Hκ₀)(2 + √2)`, half the bound; ratio 6.828390 at k = 34 and 6.828401 at k = 35 against 6.8284 | true | none |
| 4.8 admissibility, Supplies, tint | 3/4, 1/3; w = u = 1; L = 4, m = 4, 2 | 4·(3/4) = 3; b not inside b; (1, 1, 1, 1) and (1, 1, ϖ, ϖ) | true | none |
| 4.9(a)–(c) gate step (headline) | F = ℚ; Galois or not | a field with a ring map to ℚ is ℚ, not totally complex: Engines vacuous over ℚ; the library's transmission concludes for every number field, GateStep is its restriction; `gates` composes transmission with `Console.supply` | true | none |
| Addition (i) | ℤ/2, X = Z, W = 0; uniform on G; S₃, φ = id and φ = sign, 3000 random laws with X independent of (Z, W) | dependent: 2 log 2 against log 2; uniform: 2 log abs(G) on both sides; random: max(lhs − rhs) = −0.072801; relabelling `(u, v) ↦ (u, v·φ(u)⁻¹)` sends `(XZ, Wφ(Z))` to `(XZ, Wφ(X)⁻¹)` | true | none |
| Addition (ii) | ℤ/2, B = Y; S₃, φ = id and φ = sign, 3000 random independent laws | dependent: 2 log 2 against log 2; random: max(lhs − rhs) = −0.009641; the claim is `H(X ∣ V) ≤ H(X ∣ S)` with V = YX, S = Bφ(V) | true | none |
| Addition, Lean form | `#check @` of both; one-tactic probe | binders as in the unit (X independent of (Z, W); B independent of (Y, X) and Y of X; finite sets containing the values); `rfl`, `simp`, `infer_instance`, `le_rfl`, `positivity` close neither | not padding | none |
| Comparison, imports | import closure over the cached library | Transmission.lean: 99 files, none of Analytic/Zeta, Analytic/DES or PNT; Realize/Console.lean: 82, none; Gates.lean: reaches Analytic/PNT.lean and ERH Price.Defs through Flowering.lean and MNP.lean; Fees.lean imports PNT files directly | sentence on direct imports false | C01 |

## Verified sound

- **Principles.** No route-specific shortcut, no re-planned roadmap, no copied passage, no algorithm, no `set_option`, no sorry'd data. Supply is one-directional: PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartIII, PressureLawsAndTaggedPacketsPartIV and ArithmeticTensorProductFormulaPartX are earlier in the merge order; the later parts appear only as consumers or as owners of what is left out.
- **Sources, the seeded sample (9 of 9 sections).** OAI26RHE: 3.4.26.1 (p. 214), Definition 3.92 (p. 215), the inequality for aligned entropies with (A, B) independent of C (p. 216), 3.6 and 3.6.1 (p. 242), 3.6.3 with Definitions 3.113, 3.114 (p. 244) and 3.115 (p. 245), 3.6.4 with Definition 3.117 and Lemma 3.118 (p. 246), Lemmas 3.121 (p. 250), 3.122 (p. 251), Definitions 3.123 (p. 252), 3.124 (p. 253), 3.6.6 and 3.6.7 (p. 255), 3.6.8 (p. 257), Lemma 3.130 (p. 264), 3.6.14 (p. 278), 3.6.15 (p. 280), 3.6.16 (p. 282): all 21 at the printed pages given. Tao10: Theorem 1.10, inequality (16), p. 5, and its proof on pp. 8–9, for independent variables in an additive group. OAI26lib, read as text at the commit named: Flow/Deck.lean (Var, Var.Rel with its two constructors, Deck as a Quot), Flow/Rank.lean (all 36 declarations of the Locators of 1.2, with the hypotheses of dpi, dpi′, Full.ent_dpi, ruzsa_map, FullAt.rank_fusion as in 1.2), Gate/Planes.lean (Below, Ceiling, Same, Compatible, tilt, tilt_flip), Gate/Stage.lean (the fields of Stage against 2.3(d), one by one), Gate/Rates.lean, Boxes.lean, Track.lean, Gate/Game.lean (Watch, Game, Win, Get and its rules, Integer, Live with the constants 32g), Gate/Microscope.lean (Index, ultra, the choice lemma, offset), Test/Radio.lean, Tuner.lean, Station.lean (Station, post, home, Step), Test/Console.lean (Safe, watch, Console, Games, lanes), Realize/Fee.lean, Barrier.lean, Realize/Console.lean (supply under Angular and Grading), Zoom.lean (Half, Zoom, Digits, DigitSupply), Layout.lean (Supplies, tokError, tint, Layouts with its order of quantifiers), Flowering.lean (GateStep), Test/Transmission.lean (ConsoleSupply, transmission), Gates.lean (gates). No `sorry` or `axiom` in the seven files I searched (Transmission.lean, Realize/Console.lean, Rank.lean, the data-processing file, Microscope.lean, Game.lean, Gates.lean).
- **Library names at the pin**, each opened: `IsIntegralClosure.isLocalization` (Mathlib/RingTheory/DedekindDomain/IntegralClosure.lean), `isLocalizedModule_iff_isBaseChange` (Mathlib/RingTheory/Localization/BaseChange.lean), `IsLocalizedModule.eq_zero_iff` (Mathlib/Algebra/Module/LocalizedModule/Basic.lean), `NumberField.RingOfIntegers.basis` (Mathlib/NumberTheory/NumberField/Basic.lean), `Filter.Germ.const_inj` (asks a proper filter) and `Filter.Germ.LiftPred` (Mathlib/Order/Filter/Germ/Basic.lean), `Ultrafilter.of`, `Ultrafilter.of_le`, `Ultrafilter.eventually_or` (Mathlib/Order/Filter/Ultrafilter/Defs.lean), `NumberField.IsTotallyComplex` (Mathlib/NumberTheory/NumberField/InfinitePlace/TotallyRealComplex.lean), `AddMonoidHom.coprod` (Mathlib/Algebra/Group/Prod.lean). The README has no backticked name of its own, so there is none for `Suggested.lean` to declare.
- **Elaboration.** `lake env lean` on `packages/PressureLawsAndTaggedPacketsPartV/Suggested.lean` from the content checkout: exit 0, no message; the file declares nothing, so there is no `sorry` warning and nothing for the padding probe. The two declarations of the addition, appended to a copy of `TauCetiRoadmap/EntropyAndSourceCoding/Suggested.lean`: 17 `sorry` warnings, two of them the new statements, and no other message.
- **Headline theorems.** Three, from the Summary: the Ruzsa inequality for decks (1.2(e)), the germ stage (2.5(c)), the gate step from its premises (4.9(b)). None is statable at the pins: neither pinned library has flows, scenes, actions, stages, setups or engines, and the module docstring names each headline and the missing carriers. Nothing is padding.
- Downstream use: the gate step from its premises, 11 clauses: number field F Galois over ℚ → Mathlib; scene → PressureLawsAndTaggedPackets §1.1; tripods datum on seven axes → ArithmeticTensorProductFormulaPartX §4.3 through 2.3(a); setup over (F, S) → PressureLawsAndTaggedPackets §1.9; Laws → its §2.5; Engines(P, C) → its §2.10; the prism statement → PressureLawsAndTaggedPacketsPartIII §3.7; Local → PressureLawsAndTaggedPacketsPartIII §4.10 through 4.8(a); DigitSupply → 4.8(b); Layouts → 4.8(c) with PressureLawsAndTaggedPackets §§2.9, 2.10; its status → OAI26lib Sharp/Gates.lean, `gates`. Not in Lean: no carrier at the pins.
- Downstream use: the Ruzsa inequality for decks, 7 clauses: flow with the flow laws → PressureLawsAndTaggedPackets §§1.7, 1.8; decks → 1.1(a); abelian groups and a homomorphism → Mathlib; map, independent sum, flip → 1.1(c); ent → 1.2(a); the inequality → 1.2(g) from 1.2(b), (d); those → PressureLawsAndTaggedPacketsPartIV §1.1(e), (f). Not in Lean: no flow at the pins.
- Downstream use: the germ stage, 8 clauses: scene → PressureLawsAndTaggedPackets §1.1; action over a field → 2.3(b); tripods datum with line apartments → ArithmeticTensorProductFormulaPartX §4.3 and the Conventions; partitions → 2.5(b); ultrafilter finer than the filter of large indices → Mathlib `Ultrafilter.of`, `Ultrafilter.of_le`; germs → Mathlib `Filter.Germ`; stage → 2.3(d); the embedding → Mathlib `Filter.Germ.const_inj`. Not in Lean: no scene at the pins.
- **Duplication.** Decks, stages, watches, games, consoles, Digits, Layouts, GateStep: in no other roadmap on main or at an open head. The Ruzsa inequality of PressureLawsAndTaggedPacketsPartXI §3.8(a) is the special case for two one-desk decks at start 0, and the Scope says how 1.2(e) differs. The addition: no roadmap states an entropy inequality for sums or products of independent labels in a group; EntropySpeedAndLiouvillePropertyOfRandomWalks names outside formalisations of one and uses none; Mathlib has the set forms only (Mathlib/Combinatorics/Additive/PluenneckeRuzsa.lean); the pinned Tau Ceti has label entropy and no such inequality. The overlap report's line that only an open revision defines EntropyAndSourceCoding §1.4 refers to the other 1.4 of C04; this README's citations mean its own addition.
- **The supplier addition.** It belongs to Layer 1 of EntropyAndSourceCoding (a roadmap on main), stands after 1.3 in the form of that layer's units, is stated for any groups and a homomorphism, carries a needs line and no record line, cites its one source at a locator this README gives, and both statements follow from the route written (computed above).
- **Core key.** `topic = "math.NT"` with `core = true`, as the first part of the family has.
- Overlap check: read PressureLawsAndTaggedPacketsPartIX, PressureLawsAndTaggedPacketsPartXII, PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartXI, ArithmeticTensorProductFormulaPartVII (no roadmap on main is close); shared: the Ruzsa inequality for the flow entropy, owned in the special case by PressureLawsAndTaggedPacketsPartXI §3.8(a) and in general here, with the difference stated; ArithmeticTensorProductFormulaPartVII shares the words "stage" and "deck" for unrelated notions (stages of a protocol, a deck of mixers); nothing else shared.
- Source independence: 8 passages compared with 3 sources (the aligned-entropy paragraph, the ultrapower paragraph and Definitions 3.113–3.115 of OAI26RHE; the docstrings of Game and Stage in OAI26lib; Tao's proof of (16) against the route of the addition), none shared beyond six consecutive words that the mathematics forces; largest share OAI26lib, about 260 declaration names in 9 Locators paragraphs against 14 mentions of OAI26RHE and 1 of Tao10; contents compared with the manuscript's 3.4.26.1 and 3.6.3–3.6.16 and with the library's folders: Layer 2 ↔ 3.6.3, Layer 3 ↔ 3.6.6–3.6.8, Layer 4 ↔ 3.6.4, 3.6.5, 3.6.14–3.6.16, not in the source's order, and the order of Layers 2, 3, 4 is forced by the needs of 2.4, 3.6, 3.7 and 4.9: independent.
- Research link: the roadmap states the gate step of OpenAI's 2026 preprint on the Riemann hypothesis for elliptic curves over ℚ (its 3.6.3–3.6.8) as its Lean library has it; the deck inequality of Layer 1 is the flow counterpart of the entropy form of Ruzsa's triangle inequality in Tao (2010). README motivation, OAI26RHE, OAI26lib and Tao10 as read.
- Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the three headlines and all central notions are carried by the OpenAI mathematics collection (github.com/openai/math, preprint and Lean library, unrefereed), which meets the tests of published mathematics, personal mathematics and importance and fit. Field: mathematics (number theory). No author of a cited source matches the package's author.
- Filed text: 9 sections and the 5 paragraphs before them compared (board issue 40909); departures: none. Seven claims of the filed §§6–7 are carried as citations of PressureLawsAndTaggedPacketsPartX, to which the triage moved them to keep the supply one-directional (C02 and the last section); the filed sentence on imports is carried without its clause on Fees.lean (C01).

Dependency check:

    depcheck: 95 roadmaps, 407 edges, 0 problem(s)

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd)
    sections: 0 finding(s) against 177f96477dd2 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Both pass only in the unsigned form of R01; with the signs the dependency check still reports 0 problems (97 roadmaps, 415 edges) and the section check reports the five citations of the three board texts as unresolved.

## Not verifiable

- The constants of the outline of 4.9 beyond step 1 (`A = max(e^(10⁶), 10⁴⁰C₀)`, `B = 1000(16C_K + W + 1)`): I read the library's Fuel and the opening of transmission, not the definitions these constants come from. The outline is marked as orientation.
- The import closures of Transmission.lean and Realize/Console.lean: five files of those closures were not available to me as text (Analytic/RMS.lean, Analytic/Shuffle.lean, Cash.lean with Cash/L.lean, WBase.lean, Gate/Correction.lean), so their own imports are unchecked.
- "Proved in the collection's Lean development": checked as text (closed terms, no `sorry`); nothing was built.
- PressureLawsAndTaggedPacketsPartIII, PressureLawsAndTaggedPacketsPartIV and ArithmeticTensorProductFormulaPartX were read as accepted designs on the board; their ids can still move.
- What PressureLawsAndTaggedPacketsPartVII, PressureLawsAndTaggedPacketsPartVIII and PressureLawsAndTaggedPacketsPartX use or prove: they have no text (C02).
- The journal of Tao10 (Combin. Probab. Comput. 19) is taken from the manifest; I read arXiv version 5 only.

## Source issues

- none

## For the human reviewers

- Sequencing: three suppliers (PressureLawsAndTaggedPacketsPartIII, PressureLawsAndTaggedPacketsPartIV, ArithmeticTensorProductFormulaPartX) are board designs, not roadmap pull requests; with the citations signed as R01 asks, the section check cannot resolve them until they are submitted.
- Filed claims moved: seven claims of the filed §§6–7 (board issue 40909) are left to PressureLawsAndTaggedPacketsPartX, which is a filed target with a triage and no text; until it is written they are stated nowhere.
- Licence: the README restates definitions and statements of the Apache-2.0 library openai/math under the library's own names (`README.md`, the Locators paragraphs); the library files carry no copyright line, per the filed text.
- Scope: in scope only by the maintainers' decision 1; both sources that carry the headlines are machine-written and unrefereed (`sources.toml`, OAI26RHE and OAI26lib).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b2216836d1f42f750df96840cf0d54e875942e2a", "job": "REV-PKG-PressureLawsAndTaggedPacketsPartV", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-l"} -->
