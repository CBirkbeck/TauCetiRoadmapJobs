<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44482#issuecomment-8048493328 -->
Review (claude) of 36317db

Verdict: accepted

**Source independence:** 13 passages compared with 2 sources, none shared; largest share OAI26lib, a locator line in each of the 23 sections against 13 with a manuscript counterpart; contents compared with OAI26lib (its folder tree): layers are not one to one, order forced by the needs lines except the place of Layer 3.

**Research link:** the README's opening and OAI26TSF: the translator, the table operator and their crossings are steps of the simultaneous arithmetic realization (OpenAI 2026, Theorem 9.27) and of the simultaneous representation (Theorem 14.4), which that preprint uses for finiteness of Tate–Shafarevich groups; rests on both the README and the source.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the tests of published mathematics, personal mathematics and importance for OAI26TSF and OAI26lib, both unrefereed (openai/math, 2026), which carry every headline; the field is mathematics (number theory); the sources' author (OpenAI) is not the pull request's author; the lowest rung rests on roadmaps not yet in the library.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: the one finding of the first round (the fresh desk of 2.24) is repaired, and I found no new finding. Every statement of the 15 sampled sections, of the repaired passages and of the four sections the first round had not computed (1.2, 3.6, 4.10, 5.16, 6.18) agrees with the library declaration named for it, hypotheses and constants included, and the filed text is carried without departure. There are four small corrections and one format note, none blocking; the first correction concerns the family chain in the Scope, whose citations the dependency check reads as supply. Five supplier roadmaps still have no roadmap text, so their citations were checked against their filed texts only.

## The first round's remarks, one by one

- **F01 (P2), the fresh reel of 2.24: repaired.** The statement is now the existence claim alone ("for every kit 𝒦 and every finite nonempty set α, the setup of 𝒦 has a desk on α with e = log #α and height 0"), and the witness is defined: "The *germ* on α is the reel on (α, α) with the identity as port whose shot at every clock is the configuration send(0, id) with charge 0; the fresh reel is the flight of the germ along the identity with the zero configuration". I read DT/Fresh.lean (germ, lines 24–25 of that file; cost_full 33–36; germ_stock 42–55; germ_base 62–64; germ_e 66–69; fresh 71; fresh_ready, fresh_e, fresh_ht 73–82), DT/Flight.lean (promote := flight id 0, line 150; Stock.promote, promote_e, promote_pot, lines 154–178) and DT/Grading.lean (fresh_desk, lines 79–82, with no traffic hypothesis): each of the five route bullets names the step the library takes. The vocabulary is that of PressureLawsAndTaggedPacketsPartIV §2.2 (shots with a charge, ports, stocks, the flight of a reel along f with T, heights ≥ 0, the desk of a ready reel), and the laws pair and free are those of PressureLawsAndTaggedPacketsPartII §1.3, both read at the heads of their open pull requests. The plan's entry is unchanged and sound: its owner is this roadmap, 2.24 says where the statement belongs, and the contracts list it under PressureLawsAndTaggedPacketsPartIV. No other roadmap, on main or open, states it.
- **C01, the instance of good flows: repaired.** The locator line of 1.1 now names "DT/Core.lean (the instance of Good for the flow of a setup with Grading)"; the instance is at lines 201–213 of that file, with fresh, pack and grade as the route of (f)(i) has them.
- **C02, ids of suppliers without text: repaired** in other words ("cited by the ids of the family's scheme, not by ids a text of theirs fixes"), which says what was asked.
- **C03, the quiet lyrics in the Summary: repaired.** The three conditions are those of 6.22(b) and of the library (quiet_square with Square(c, a, d, b) and four signed cell tables; quiet_add at (a, b, a + b, d) with no condition on the tables; quiet_slide under the intertwining).
- **N01–N03: applied.** No "(new)" or "written here" remains; the two Checks say that 2.24 is used by them only; item 6 of the comparison reads e^22, as Definition 9.29 (p. 262; OAI26TSF line 13044) does.
- **N04: disputed, and the reason holds.** Two open roadmaps (EntropyProfilesAndGaussianModels and PressureLawsAndTaggedPacketsPartV) each add a section numbered 1.4 to EntropyAndSourceCoding, whose Layer 1 on main ends at 1.3; the description by layer and subject stays right whichever keeps the number.

## C01 — The family chain in the Scope is read by the dependency check as supply from roadmaps this part does not use, and from its own consumers

The paragraph of the Scope that begins "The realization theorem (SimultaneousArithmeticRealizationPartV §5.24(c)) is proved in the family by this chain" (line 802) cites sections of ActivationOfProjectedProductsPartV, SimultaneousFeasibilityOfPricesPartII, SimultaneousFeasibilityOfPricesPartIV and of Parts III–V of this family with a section sign. The dependency check now reports the first two, which have gained texts since the first round, as suppliers of this part ("supplier ActivationOfProjectedProductsPartV of SimultaneousArithmeticRealizationPartII is not in the merge order; it must be inserted before SimultaneousArithmeticRealizationPartII", and the same for SimultaneousFeasibilityOfPricesPartII), although no needs line names them and the plan's list of suppliers does not have them. On a copy of the README without that paragraph both notes go; so the same reading will make this part a consumer of Parts III–V, which consume it, as soon as they have texts.

The chain is the filed text's and stays. The smallest change is to its form: either put the paragraph under "Downstream consumers" (on a copy so arranged the check reads no supply from it), or name the sections of the later parts in words, as SimultaneousFeasibilityOfPricesPartII does for the same chain ("in the section that family numbers 20").

## C02 — The closing remark of 4.13 gives the reverse estimate a form and a cost that its owner does not state, and a cost above the one 4.12(b) already proves

The sentence "With the reverse estimate of SimultaneousFeasibilityOfPricesPartIII for every working machine, (d) gives the reverse estimate for this machine at cost 2·vol(a)/N + 6·s^8·vol a; that consequence is the theorem of SimultaneousFeasibilityOfPricesPartIII" (line 496) would send a reader to that roadmap for a statement with these constants. Its filed text states the estimate for the machine of a ready expedition, for vol α ≤ H, at 7·fee(vol α) (its section 13(b)); what gives the README's number is its trampoline (its section 3(b), err = ℓ + 3ε) with ℓ = 2·vol(a)/N and ε = 2·s^8·vol a, which I recomputed: 2·vol(a)/N + 3·2·s^8·vol a. And 4.12(b) itself is the estimate H_τ(U; f) ≤ H_(τ+{w})(U + w@0; T_w f) + 2·vol(a)/N, without the second term. Say that the number comes from the trampoline of SimultaneousFeasibilityOfPricesPartIII §1.3 applied with the fees of (d), or leave the number out.

## C03 — The Conventions count two clauses without a declaration of their own; the proof clause of 2.5(d) is a third

"Every statement of Layers 1–6 has a declaration … except two clauses" (line 21) names 1.1(f)(ii) and 4.13(d). Section 2.5(d) also asks to prove that the flow of the kit of a rolling theater is good; Gate/Ord/Pile.lean has the definition Theater.Rolling (lines 113–115 of that file) and no such statement, and the status line of 2.5 calls (d) a definition. It is 1.1(f)(ii) applied to the traffic of a rolling theater: say so in the Conventions sentence, or mark the clause in 2.5 as that corollary.

## C04 — Two terms of the Scope are used without the owners the filed text names for them

The Scope speaks of "studios with a bank arena over 2" and of "the wallet bank of a ready expedition". The notation paragraph of the filed text says whose these are (a bank arena is that of ActivationOfProjectedProductsPartIV, its section 1(d); a wallet bank that of SimultaneousFeasibilityOfPrices, its section 12(e)); the list "Words with other meanings" carries the other senses of that paragraph and not these two. Add them there, in words (see C01 for why not with a section sign).

## N01 — The list of roadmaps cited at their README ids is short

Line 42 names four roadmaps; PressureLawsAndTaggedPacketsPartIII (§3.7), PressureLawsAndTaggedPacketsPartXI (§§1.2(b), 2.5(a)), ActivationOfProjectedProductsPartV (§3.14) and SimultaneousFeasibilityOfPricesPartII (§5.17(e)) are cited the same way, and each of those sections exists at the head of its open pull request.

## Questions for the author

- The plan has one target for 3.8 although its clauses (a)–(c) have different needs ((c) alone uses the activation inequality). The first round asked; the plan is unchanged. Is one target intended?

## Verified sound

**Adversarial table** (values computed in this round; the sampled sections, the repaired passages, the headlines and the sections the first round had left without values).

| Statement | Instances tried | Values on each side | Result |
| --- | --- | --- | --- |
| 2.24, existence | #α = 1; #α = 3 | e = log 1 = 0, ht = 0; e = log 3 ≈ 1.0986, ht = 0 | holds (fresh_desk, every kit) |
| 2.24, the germ's site | shot send(1, id) in place of send(0, id), #α = 2 | bills still 0; rate = C(send(1, id) + send(1, id)) = 0·log 2 = 0 by pair at a step of length 0, against log 2 ≈ 0.693 | the site 0 of the definition is what gives the rate; wrong variant excluded |
| 2.24, height | pot and cap | pot_fresh(0) ≤ pot_germ(0) = 0 (germ_base), cap ≥ 0, so ht ≤ 0; ht ≥ 0 | ht = 0 |
| 1.1(e), first inequality | x = 0 | ent(b + map y) ≤ ent(b + map y) + δ(y), with δ(y) = ent(y + y) − ent(y) ≥ 0 | holds |
| 1.1(e), second | b = 0, x = y in the first | ent(map y + map y) − ent(map y) ≤ δ(y) + δ(y) | 2·δ(y), as stated |
| 1.1(e), third | φ = ψ = 0 | ent(b) ≤ ent(b) + 5·δ(x) | holds |
| 1.1(f)(i) | the three clauses against the instance | fresh: identity signal, ht 0, e = log #A; pack: merge then image, ht_y ≤ ht_x ≤ h(c); grade: kernel and block | identical |
| 1.2(c), (d) | I = ∅; #I = 2 with ent(x) = log 2 | empty sum, ent 0; ent(block) = 2·log 2 ≈ 1.386 against log 2 ≈ 0.693 for the diagonal push; map(Πx, pr_i) = x_i | holds; the Check separates block from diagonal |
| 1.2(a) | I a point | mk(c × c, (s, s), (ω, ω′) ↦ f(ω′)) = mk(c, s, f), an unused factor dropped | holds |
| 2.4(b) | I a point; I = ∅ | deck of ⊗x and x̄ each ≤ the other; empty family: ht ≤ 0 and ≥ 0 | hold; carrying alone needs traffic, as in together_carry |
| 3.6(a), fresh seat | τ = start{w}, A = w@0, f = w, rate log 2 (root of w already in τ) | left side H(w@0; (w, w)) = log 2, right side log 2 + log 2 | the hypothesis root(w) ∉ roots(τ) is needed and is stated |
| 3.6(c), disjoint parts | s = t = {root z}, f = g = z, rate ρ > 0 | H₀(s; (z, z)) = ρ against 2ρ | disjointness needed and stated |
| 3.6(c), (e) | s = ∅; batch over I = ∅ | wings(A, ∅) = A, Hw = H_τ(A; f); both tests 0 | hold |
| 3.7(b), Safe(a, b, 0, 0, 2b) | b = q = 1/2; b = q = 0.3; b = q = 0.6 | 2·0.5 = 1; 1.6·0.7 = 1.12 and −0.4·0.7 = −0.28 ≥ −1; 2.2·0.4 = 0.88 < 1 | holds exactly up to b = 1/2 |
| 3.7(c) | η = 2b in (b) | (xCap − val) + 3·2b·xCap = (xCap − val) + 6b·xCap | as stated (liftH) |
| 3.8(b) | μ = s², ℓ = 1/2; ℓ = 2 | (1 − s²)/2 ≥ 1/2 − s²; −(1 − μ) ≥ −1 − s² | holds, xCap ≥ 0 |
| 3.8(c) | a = π/2 | 2k + 1/(π/2) = 2k + 2/π | constant right (Warm.bound) |
| 3.9(d) | the hypothesis divided by #Bis | V − L·V − s²·V ≤ ρ + s/2, s²·V ≤ s·(s·G²) ≤ s/2; (2k + 2/δ)·H·leak = 2k·H²·δ + 2·H² | V ≤ ρ + L·V + s |
| 4.10(a) | e = id | cf_id(z, x) = 1 if z = x, else 0 | formula returns coord(σ)(z) |
| 4.11(c) | q = v, d = 0, b = 1; q = (1 + s^10)v, b = −1 | 1 ≤ s^8(1 − v) + 1; −1 ≤ −1 − s^10 + s^8(1 − q) | holds (s^8(1 − q) ≥ s^10) |
| 4.12(b) | b = 2v, loss s² | (2s² + 12ε²)·vol a ≤ 14s²·vol a ≤ s^(1/10^4)·vol a ≤ vol(a)/N, since 14 ≤ s^(−1.9999) | vol(a)/N; with the row-0 tail, 2·vol(a)/N (loop_high, loop_fee, pass_high) |
| 4.13(d) against (b), (c) | vol a ≤ H; empty shape | s^8·H ≤ 1/H; 2/N ≤ 1/G^64; fees 0 against dust > 0 | (b), (c) follow; forward and active in the library are pass_fee and pass_high with the fee enlarged |
| 4.13, closing remark | trampoline with ℓ = 2·vol(a)/N, ε = 2·s^8·vol a | ℓ + 3ε = 2·vol(a)/N + 6·s^8·vol a | arithmetic right; see C02 |
| 5.15(b) | V₁ = V₂, w₁ = w₂ = c = 1 | 2·beam against beam, equal up to ≡ only if beam ≡ 0 | interior-disjointness needed |
| 5.16 | 𝒯′ = −𝒯; σ = 0; Λ = 0 | O_0 f = 0; post(0, 𝒯) = 0 and 0 ∘ O_𝒯 f = 0; O_𝒯(0) ≡ 0 | consistent with each other and with O 0 ≡ 0 |
| 5.17(b) | L = 1, ρ = 0 | V ≤ V + s | trivial there, as the Check says |
| 5.17(a), sizes | both sides of fan | #Bis·#r·#rows·#slots·#D on each | equal |
| 6.18(a) | y = x; z = x | H(x − z) ≤ 0 + H(x − z); 0 ≤ H(x − y) + H(y − x) | holds, equality in the first |
| 6.19(c) | y centred near x | (s³·vol + d) + s³·vol + (s³·vol + e) | 3s³·vol a + d + e |
| 6.20(a) | slopes | fuel ≥ 2/(ε·s^100) − s^100/(2ε) ≥ 1/ε ≥ s^(−10^6); cell ≤ 2d ≤ 2s^(−10^(−5)) | disjoint |
| 6.21(c), (d) | losses 2s^5 each | 3s³·G² + 4s^5 ≤ s² as 3·s^(1 − 2/10^4) + 4s³ < 1; s^5 + s² ≤ 2s² ≤ 1/H | holds |
| 6.22(a) | the four listenings | s^5 + s^5 + 2s^5 + 2s^5 | 6s^5 |
| 6.22(b), square | Square(𝒯_c, 𝒯_a, 𝒯_d, 𝒯_b) | response in the second factor play_c play_a x₁ − play_d play_b x₁, bounded by 6.21(c) at (c, a, d, b) | order of the four tables right |

**Sources.** OAI26lib: I opened 38 files of the library at the commit the manifest records (the Gate, Flow and LEX files below in full; the DeskTheory files at the declarations named) and compared statement with declaration for 1.1 (Flow/Pack.lean, Flow/Raw.lean), 1.2 (Flow/Pi.lean), 2.4 (Gate/Ord/Family.lean, Solo.lean), 2.24 (above), 2.5 (Gate/Ord/Pile.lean), 3.6 (Gate/Lesson/Pair.lean, Bounce.lean, Wings.lean; LEX/Deploy.lean to_roots and from_roots, LEX/Roster.lean feed_vec), 3.7 (Gate/Drum/Return.lean), 3.8 (Gate/Cert/Common.lean), 3.9(c)–(e) (Gate/Cert/Use.lean), 4.10 (Gate/Move/Slot.lean, Tune.lean), 4.11(c) (Gate/Move/Thrust.lean), 4.12 (Gate/Move/Virgin.lean, Free.lean), 4.13 (Gate/Move/Machine.lean), 5.15 (Gate/Wave/Algebra.lean), 5.16 (Gate/Wave/Effects.lean, Actions.lean), 5.17 (Gate/Wave/Festival.lean), 6.18 (Gate/Song/Track.lean), 6.19 (Gate/Song/Center.lean), 6.20 (Gate/Wave/Cross.lean, Square.lean), 6.21 (Gate/Song/Gear.lean, Band.lean) and 6.22 (Gate/Song/Echo.lean, Response.lean). Every declaration named on the locator lines of these sections is in the file named, and in each case hypotheses, quantifiers and constants agree with the README (for instance: the entropy preorder quantifies over every group, homomorphism and deck; routed_trip has w_i ≠ 0 → w_i = c, interior-disjointness for i ≠ u with both weights nonzero and the cover only when c ≠ 0; festival has rate(pump) ≤ H_τ(A; w) + H·leak and concludes vol S ≤ ρ + (L·vol S + s); absorb concludes vol S + dust). OAI26TSF: the manuscript locators of the sampled sections resolve at the printed pages given (Definitions 8.55, 8.56 and Section 8.7.2 on p. 220; Definition 8.61, Assumption 8.62, Lemma 8.63 on p. 222; Theorem 8.64 and Section 8.7.4 on p. 223; Section 8.7.5 on p. 224; Theorem 9.27 on p. 260; Definitions 9.29, 9.30 and Section 9.5 on p. 262; the three named passages on pp. 265–266; Theorem 14.4 on p. 391; Section 14.3.1 on p. 392, "Bounding the rank of a circuit by entropy" on p. 393, Section 14.3.2 with its named passage on p. 394, Section 14.3.4 on p. 395); the running heads of pp. 262 and 391 carry those numbers. The author flagged no locator as unverified.

**Duplication.** Mathlib at the pin: `Equiv.prodAssoc` and `Equiv.piSplitAt` (with decidable equality) in `Mathlib/Logic/Equiv/Prod.lean`; `Nat.le_ceil` and `Nat.ceil_lt_add_one`, the latter with 0 ≤ a as the contracts say, in `Mathlib/Algebra/Order/Floor/Semiring.lean`. The pinned Tau Ceti has no deck of a flow (its only "deck" is a deck transformation). A search of main and the open roadmaps for the fresh desk of every kit, the germ, the entropy preorder, budgets of decks, good flows and joint packets finds no other statement of them; PressureLawsAndTaggedPacketsPartIV names the fresh desk only inside the route of its 2.3(a).

Overlap check: read PressureLawsAndTaggedPacketsPartIV (2.2, 2.3, 5.11), PressureLawsAndTaggedPacketsPartV (1.1, 1.2), PressureLawsAndTaggedPacketsPartXI (1.2, 2.5), PressureLawsAndTaggedPacketsPartII (1.3), ActivationOfProjectedProductsPartV (3.14 and its scope) and the scope of PressureLawsAndTaggedPacketsPartXII; nothing shared (decks, rank, ent and fusion are PressureLawsAndTaggedPacketsPartV's and are cited; merges under Grading in PartXI are compared only; no roadmap on main is close).

**Supplier order.** Dependency check, on the README as it stands:

    candidate: SimultaneousArithmeticRealizationPartII is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartV (the intake inserts it when its design is accepted)
    note: supplier ActivationOfProjectedProductsPartV of SimultaneousArithmeticRealizationPartII is not in the merge order; it must be inserted before SimultaneousArithmeticRealizationPartII
    note: supplier SimultaneousFeasibilityOfPricesPartII of SimultaneousArithmeticRealizationPartII is not in the merge order; it must be inserted before SimultaneousArithmeticRealizationPartII
    depcheck: 119 roadmaps, 551 edges, 0 problem(s)

No UPWARD or CYCLE line; the two notes are the subject of C01. Section check: citations of roadmaps not on main were read at the heads of the open pull requests of PressureLawsAndTaggedPackets, PartII, PartIV and PartV; 108 lines, all "UNRESOLVED: … no roadmap has that name", for ActivationOfProjectedProductsPartII (43), SimultaneousArithmeticRealization (36), ActivationOfProjectedProducts (23), SimultaneousFeasibilityOfPrices (3) and SimultaneousFeasibilityOfPricesPartIII (3); no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. The same 108 lines as in the first round: those five roadmaps are packages on the board with a filed text and no roadmap text, the citations are the filed text's, and the ids are the family's scheme (which ActivationOfProjectedProductsPartV and SimultaneousFeasibilityOfPricesPartII, now readable, use in the same way: "Part II §4.15(c)", "§17(e) … is 5.17(e)"). The planned section 2.24 is declared by the plan's one `gaps` entry and reviewed above.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.24 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, open head | yes | shots, charges, ports, stocks, flights, credits ≥ 0, heights ≥ 0, the desk of a ready reel |
| 2.24 | PressureLawsAndTaggedPacketsPartII §1.3 | yes, open head | yes | free; pair: C_v(record(p, id) + record(q, id)) = d·log #α for Step(p, q, d) |
| 1.1 | PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2 | yes, open head | yes | clauses 1.2(a)–(d) and (f) as the route cites them; the last clause of (c) is the inequality of (e) for full y |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes, open head | yes | clause (a): flow laws for every kit, Grading from traffic, traffic from an estate under WAPI |
| 1.1 | PressureLawsAndTaggedPackets §2.3 | yes, open head | yes | the fresh, ticket, merge, image and kernel clauses |
| 4.12 | PressureLawsAndTaggedPacketsPartIV §5.11 | yes, open head | yes | the fresh sector station; its openness is taken from ActivationOfProjectedProductsPartII (filed section 16(c)) |

**Completeness.** 23 sections, each with a needs line, a locator line and a status; every layer ends with its dependencies; the Checks of the sampled sections and of the repaired ones were evaluated (table above) and are true, and each excludes a named variant or treats a degenerate case. The organisation is the design's own (see the arrangement below). No process words, no machine path, no TeX in the README, the plan or the manifest.

**Headlines and downstream use** (a design has no Lean file; nothing was elaborated).
- Downstream use: the translation machine (4.13(a)–(d)), 6 clauses: machine, Works, Forward, Active → SimultaneousFeasibilityOfPricesPartIII, filed section 4 (no README yet); tuned → 4.10(b); spring → 4.12(a); refinery, motor, T_w → 4.11; delay 1/v and the fee → 4.11(c); the activation inequality of space(r) → ActivationOfProjectedProductsPartII, filed section 15(c) (no README yet), proved in ActivationOfProjectedProductsPartV §3.14(c).
- Downstream use: the festival (5.17(b)), 6 clauses: Ready table → SimultaneousArithmeticRealization, filed section 2(e) (no README yet); mic, pump, O_(w,𝒯) → 5.14; foot, trace, H_τ → ActivationOfProjectedProducts, filed sections 7 and 11 (no README yet); seats of spring(S r) → 4.12(a); leak → 3.9(d), 5.14(c); the conclusion → 3.8(c), 3.9(c)–(e).
- Downstream use: absorption of graphs (6.21(d)), 5 clauses: frame, track, H → 6.18; gear, go → 6.21(a), 4.11; band, play, graph → 6.21(b), (d), 5.14; signed cell table → SimultaneousArithmeticRealization, filed section 2(a) (no README yet); dust → SimultaneousFeasibilityOfPrices, filed section 5 (no README yet).
- The Summary opens with the three end goals and the chain to them (the realization theorem of SimultaneousArithmeticRealizationPartV, through Parts III and IV), as the filed text gives them; ZerosOfEllipticLFunctions and RankAndOrderOfVanishing are open roadmaps and TateShafarevichFiniteness is on main.

**Copyright, licences and scope.** Wording: 13 passages set beside their sources (with the library's docstrings: the definitions of 2.24, 6.19(a), 5.15(b), 5.17(b), 6.21(d), 4.12, 3.7(b), 6.22(a); with the manuscript: Definition 9.29, the statements under Definition 8.56, Lemma 8.63, Sections 14.3.2 and 14.3.4); no shared sentence, only formulas and names (the longest shared run is seven words, the names of three laws in item 9 of the comparison, against OAI26TSF line 19649). Arrangement: the library has the largest share. Its folders are Flow and, under Gate, Ord, Lesson, Drum, Cert, Hop, Move, Wave and Song; Layer 3 gathers Lesson, Drum, Cert and Hop, Layer 6 takes Song with two files of Wave, and Layer 2 adds a statement from DeskTheory, so the layers are not one to one; the order of Layers 4, 5, 6 is forced by the needs lines of 4.11, 4.12, 5.14, 5.17, 6.20 and 6.21, and that of Layer 2 after Layer 1 by 2.3; Layer 3 could stand before Layer 2. The six layers are those of the filed text. No finding. Reuse: no table, figure or data is taken over.

Source independence: 13 passages compared with 2 sources, none shared; largest share OAI26lib, a locator line in each of the 23 sections against 13 with a manuscript counterpart; contents compared with OAI26lib (its folder tree): layers are not one to one, order forced by the needs lines except the place of Layer 3.

Research link: the README's opening and OAI26TSF: the translator, the table operator and their crossings are steps of the simultaneous arithmetic realization (OpenAI 2026, Theorem 9.27) and of the simultaneous representation (Theorem 14.4), which that preprint uses for finiteness of Tate–Shafarevich groups; rests on both the README and the source.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the tests of published mathematics, personal mathematics and importance for OAI26TSF and OAI26lib, both unrefereed (openai/math, 2026), which carry every headline; the field is mathematics (number theory); the sources' author (OpenAI) is not the pull request's author; the lowest rung rests on roadmaps not yet in the library.

Filed text: 23 sections compared (and the scope, deep-terms, status, owned-elsewhere, notation and scale paragraphs); departures: none. Carried as citations of their owners, as in the first round: the traffic of a kit of filed section 4(b) (PressureLawsAndTaggedPacketsPartIV §2.2) and the four facts of filed section 15(c). The fresh desk of the null pile, filed with a citation of Grading's fresh desk, is taken from 2.24 for every kit, which is what the library's null pile does (Gate/Ord/Pile.lean, nil, from the kit's fresh_desk on a point). C04 concerns two attributions of terms in the filed notation paragraph, not a statement. Beyond the filed text: 1.1(f), 2.24 with its witness, 4.13(d), the proof clause of 2.5(d), the Checks, the family paragraph and the closing remark of 4.13 (C02).

## Not verifiable

- The five suppliers SimultaneousArithmeticRealization, ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII, SimultaneousFeasibilityOfPrices and SimultaneousFeasibilityOfPricesPartIII have no roadmap text on main, in an open pull request or in the merge order. Their citations in the sampled sections were checked against their filed texts where I opened them (ActivationOfProjectedProductsPartII, filed section 16; SimultaneousFeasibilityOfPricesPartIII, filed sections 3, 4 and 13) and otherwise rest on the first round's check; the layer numbers of their ids cannot be checked against anything.
- The values of post and pre at the identity scalar (the second Check of 5.16) depend on a definition of SimultaneousArithmeticRealization that I did not open.
- No Lean file exists at this stage; nothing was elaborated.
- Automatic checks set aside as false positives: none. The 108 unresolved lines of the section check are true of the tree as it is; they are recorded here and for the human reviewers.

## Source issues

- none

## For the human reviewers

- Order of intake: five suppliers of this design (SimultaneousArithmeticRealization, ActivationOfProjectedProducts and its PartII, SimultaneousFeasibilityOfPrices and its PartIII) are board targets with no accepted text; 108 citations resolve only against their filed texts.
- Licence: the sections restate, file by file, the Lean library of openai/math (Apache-2.0 by its LICENSE file; the files carry no copyright line), in the design's own words; a later Lean file would follow its declarations.
- Licence: to read 37 further library files I told the sources service that the host of the repository openai/math, at the commit the manifest records, is the authors' own page, as the manifest's two entries already class it.
- Not tested: nothing of the two sources was unreadable.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "36317dbed6bf063c626455a712a67938eeef75d9", "job": "REV-DESIGN-SimultaneousArithmeticRealizationPartII~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
