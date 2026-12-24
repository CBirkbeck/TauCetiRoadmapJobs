<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44112#issuecomment-8014075905 -->
Red team round 1 pass b (claude) of af66cb5

Verdict: needs_changes

**Source independence:** 11 passages compared with 3 sources (OAI26RHE, OAI26lib, Tao10), none shared; largest share OAI26lib, the Locators line of 9 of 9 sections (about 250 declaration names, against 22 numbered locators of OAI26RHE and 2 of Tao10); contents compared with the folder order of OAI26lib and with the section order of OAI26RHE 3.4.26.1 and 3.6.1–3.6.16: independent.

**Research link:** the gate step is an input of the formal proofs of the OpenAI collection on zeros of elliptic L-functions, ranks and Tate–Shafarevich groups (OAI26RHE, 2026; README Summary); 1.2(e) is the flow counterpart of Ruzsa's triangle inequality for Shannon entropy (Tao 2010, Theorem 1.10, read here).

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for the three headlines, which openai/math carries (Flow/Rank.lean `ruzsa_map`, Sharp/Gate/Microscope.lean, Sharp/Gates.lean `gates`, each opened); field: mathematics (number theory); no cited author matches the pull request's author.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The citations of PressureLawsAndTaggedPacketsPartIII on the needs lines of 4.8 and 4.9 and in the Dependencies of Layer 4 carry no section sign, so the tools read "3.7" as this roadmap's own section and check nothing against Part III, although Part III can now be read

   Re-raised: F01

   A reader of the needs lines is not misled, but the merge order and the section check are built from these lines: an id after a roadmap's name with no sign is read as a section of this roadmap whenever it has one of that number, and this roadmap has a 3.7. So the edge from 4.9 to the prism statement is not checked against Part III, and the edge from 4.8 and 4.9 to its layer structures is checked against nothing.

   The repair report of the package review declined this for Part III with the reason that Part III "exists only on the board" and that the signed form gives UNRESOLVED lines. That reason no longer holds: PressureLawsAndTaggedPacketsPartIII is an open roadmap pull request, and its head has the headings "3.7 Witt prisms" (with the definition PrismAPI and its clauses fine and local fractions) and "4.10 Layer structures and Local" (ideals L_n with L_0 everything, the strictness clause, and Local with r ≥ 1), which is what 4.8(a) and 4.9(b) use. I ran the section check on a scratch copy of the README in which only these citations were signed. Its output:

       sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); ArithmeticTensorProductFormulaPartX (#8408 at 23f50cc); PressureLawsAndTaggedPacketsPartIII (#8415 at ceecbcd)
       sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

   On the README as it stands the same check does not list Part III among the roadmaps it reads.

   The repair: on the needs line of 4.8 (line 350) write `PressureLawsAndTaggedPacketsPartIII §4.10`; on the needs line of 4.9 (line 383) write `PressureLawsAndTaggedPacketsPartIII §§3.7 and 4.10`; in the Dependencies of Layer 4 (line 399) the same two forms. The citations of PressureLawsAndTaggedPacketsPartIV on the needs line of 1.2 (line 116) and in the Dependencies of Layer 1 (line 138) are not part of this finding: Part IV still has no roadmap pull request, the earlier reason holds for it, and it stays settled.

2. **F02** (P2) Seven statements of the filed text, and the filed outline of the console supply, are not in the roadmap

   The filed text (board issue 40909) states, in §6(a), that the still functions of a hue form a K-subalgebra and that, for the trivial hue, a map is frozen exactly when the radio's world vanishes on it; in the route of §6(a), that a K-valued map is frozen exactly when it is still; in §6(c), that under Probing a step is an upgrade; in §7(a), that a barrier gives Slope(l, t, tune(g ∘ f ∘ sym)) at every station; in §7(b), the split move and the ground move, each with its exact statement (a desk on Pad(e^(8g)) × α with Step(x, y, pr₂, e^(−g)) and the two barriers at t + e^(−32g) and −t + e^(−32g); for c > 0 a step of cost c to a desk all of whose stations are safe along sym); and, after §7(e), an outline of the console supply in four steps (the machine game on α × ℕ with seat the identity and base = pr₁; its liveness from the compact and split moves; a play closed by the ground move; r(i) = seat(i, 0)). Their filed status is T2.

   The README has none of these as statements. The opening of Layer 3 (line 257), 3.7(b) (line 296), the status of 3.7 (line 314) and Scope and ownership (line 437) say they are left to PressureLawsAndTaggedPacketsPartX; the split move is described in a parenthesis without its costs and offsets; and 3.7(e) keeps the status word T2 with no outline, although the Conventions define T2 as "the route is an outline naming the steps in order with what each takes". The package's own report lists the three rows as not carried, absent from the accepted design. A filed statement that is dropped is a departure whatever the reason, and here the owner named is a part of the family that has no roadmap text yet (only its filed text and triage are on the board), so a reader of this roadmap and of the roadmaps on main finds these statements nowhere. Other parts use them: the filed text of Part X cites this roadmap's §6(a) for the trivial hue and §6(c) for "the step is an upgrade".

   The statements themselves hold as filed, as far as the library shows: `Step.compact`, `Step.split` (under Grading) and `Step.ground` are lemmas of Sharp/Realize/Moves.lean under Angular, and `Console.supply` in Sharp/Realize/Console.lean follows the filed outline line by line (start cabins on α × ℕ, base `Prod.fst`, the section i ↦ (i, 0), `Step.ground` at cost b − a, r(i) = seat(i, 0)). Every one of them is statable from the definitions of 2.3–3.7 and PressureLawsAndTaggedPackets §§1.9 and 2.9; only their routes use lemmas of the calculus on one stage, which the filed text handles by locating those lemmas in the library without stating them.

   The smallest repair: state the seven claims in 3.6(a), 3.6(c), 3.7(a) and 3.7(b) as filed, with the status T2 and the library locators the filed text gives for the lemmas their routes use (the expansion of a product over slices, the separation of slopes, ports stable under the cell projections), and write the filed outline under 3.7(e); then remove them from the list of what Scope and ownership leaves to Part X, keeping there the proofs. No needs line gains a later roadmap: the routes name library lemmas, as the filed text does. If the move to Part X is to stand instead, that is a decision on the filed text which a person makes (see the last section); the package cannot make it.

**Summary.** Two findings (both P2), two small corrections and two format notes. The mathematics of the nine sections and of the supplier addition was recomputed and compared with the formal library statement by statement; no stated result was found false. The findings are a supplier citation that the tools cannot read although its supplier can now be read, and filed statements that the package does not carry.

Source independence: 11 passages compared with 3 sources (OAI26RHE, OAI26lib, Tao10), none shared; largest share OAI26lib, the Locators line of 9 of 9 sections (about 250 declaration names, against 22 numbered locators of OAI26RHE and 2 of Tao10); contents compared with the folder order of OAI26lib and with the section order of OAI26RHE 3.4.26.1 and 3.6.1–3.6.16: independent.

Research link: the gate step is an input of the formal proofs of the OpenAI collection on zeros of elliptic L-functions, ranks and Tate–Shafarevich groups (OAI26RHE, 2026; README Summary); 1.2(e) is the flow counterpart of Ruzsa's triangle inequality for Shannon entropy (Tao 2010, Theorem 1.10, read here).

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for the three headlines, which openai/math carries (Flow/Rank.lean `ruzsa_map`, Sharp/Gate/Microscope.lean, Sharp/Gates.lean `gates`, each opened); field: mathematics (number theory); no cited author matches the pull request's author.

## C01 — "The route of the Shannon proof" in the Comparison of 1.2 reads as the route of Tao's proof, which is a different one

In the Comparison paragraph of 1.2 (line 122) the sentence that cites Tao10, Theorem 1.10, "proved in its Section 2", is followed by "(e) and (g) follow the route of the Shannon proof, the three facts it needs (the triangular law, invariance under a bijective relabelling, subadditivity) being supplied by the flow laws". Tao's proof of (16) in Section 2 applies the submodularity inequality to (X − Y, Y − Z) and (X, Z) (Tao10 lines 374–379); it does not have these three steps. The route with the three steps is the one written in EntropyAndSourceCoding §1.4, as the filed text says ("(e) follows the route of the addition"). Write "follow the route written for the Shannon form in EntropyAndSourceCoding §1.4".

## C02 — The games of 2.4 quantify over "every line l" without fixing the set of axes

Layer 2 lets a stage carry a tripods datum on any set J of axes (Conventions, line 36), and a line is a triple (i, r, s) with i ∈ J (2.3(c)). A game of 2.4 sees watches whose stages are arbitrary stages over K, and "live" (2.4(b)) asks a slope "for every line l" at every watch of a scope: this has a meaning only if all the stages of the watches of one game have the same J. In the library a line is a global notion on seven axes and `Game.Live` quantifies over it (Sharp/Gate/Game.lean, `Live`; Sharp/Tripods.lean, `Axis`). One sentence at the head of 2.4 settles it: "Fix a set J of axes; the stages of the watches below carry tripods data on J."

## N01 — The Numbering paragraph speaks of "the texts filed"

In the Conventions (line 21) and in the header "Filed as" of the table, "the texts filed for the parts of the family" names something a reader of the repository cannot open. "The numbering §1–§9 by which the other parts of the family cite this roadmap" says the same without it.

## N02 — Two additions take the id 1.4 in EntropyAndSourceCoding

The open pull request that adds EntropyProfilesAndGaussianModels adds "1.4 The equality case of relabelling" to Layer 1 of EntropyAndSourceCoding, and this package adds "1.4 Entropy of products of independent labels in groups" to the same layer: the second to merge renumbers its addition and its citations.

## Supplier citations of the sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.7 | yes, open head | yes: flows, desks with nonempty finite symbol sets, contexts, Q, ent_c, reveals, Dom | |
| 1.2 | PressureLawsAndTaggedPackets §§1.6, 1.7 and 1.8 | yes, open head | yes: reads, tests, ≤, exact reads; the flow laws (product, reveal, convexity, ent ≤ rangeLog) | |
| 1.2 | PressureLawsAndTaggedPacketsPartIV 1.1 | board design only | yes: bounded, shifted and additive tests; clauses (a)–(f), the growth bound in (d), the triangular law with its equality case in (e), ent of a pair at most the sum in (f) | unsigned; settled by the earlier repair, Part IV has no pull request |
| 2.3 | PressureLawsAndTaggedPackets §§1.1 and 1.3 | yes, open head | yes: scenes, frames with a(0) = 0, momentum spaces, sites, cells with c ≠ 0 when 0 ∈ U; the six laws of a signal model | |
| 2.3 | ArithmeticTensorProductFormulaPartX §4.3 | yes, open head | yes: tripods datum on a set J with both clauses | |
| 3.6 | PressureLawsAndTaggedPackets §§1.4, 1.5, 1.7, 1.9 and 2.2 | yes, open head | yes: W(A), e^W with the laws over A_inf, signal a ring map; forward, Carries reflexive and transitive; Dom; desks, liquid, x_v; each desk Sound at x_v under Probing, and Sound asks forward | |
| 3.7 | PressureLawsAndTaggedPackets §§1.5, 1.9, 2.3 and 2.4 | yes, open head | yes: flankFee(n) = (1 + n₁/‖n‖)/2 and the flank clause of Angular with rangeLog f; Grading | |
| 4.8 | PressureLawsAndTaggedPackets §§1.4, 1.5, 2.9 and 2.10 | yes, open head | yes: Scale, Fit, Cube; designs with M, I, bands, w_i, prec_i, centres, goals, pad, v; Good | |
| 4.8 | PressureLawsAndTaggedPacketsPartIII 4.10 | yes, open head | yes: layer structures at 2 with strictness; Local with r ≥ 1 | R01: unsigned |
| 4.9 | PressureLawsAndTaggedPackets §§2.1, 2.5 and 2.10 | yes, open head | yes: the tag rule; Laws = Probing ∧ Grading ∧ Angular ∧ Sensors; Engines over Galois totally complex K with κ : K → F | |
| 4.9 | PressureLawsAndTaggedPacketsPartIII 3.7 and PressureLawsAndTaggedPacketsPartIII 4.10 | yes, open head | yes: PrismAPI with fine (Galois K) and local fractions; Local | R01: unsigned |
| EntropyAndSourceCoding 1.4 (the addition) | its own 1.1 | yes, main | yes: relabelling, conditioning on more reduces entropy, conditional entropy as an average | |
| EntropyAndSourceCoding 1.4 (the addition) | ProbabilisticAndMetricNumberTheory §5.1a and §5.2 | yes, main | yes: the chain rule `labelEntropy_pair_eq_add`; nonnegativity of mutual information | the form the supplier's own 1.1 and 1.3 use |

Citations outside the needs lines, opened as well: PressureLawsAndTaggedPackets §5.8 (Destruction under WAPI from Laws, Harvest and Rebates, route through §§2.13, 3.8, 5.2, 5.4–5.7: as the Conventions say); RankAndOrderOfVanishing §4.1, SaturationAndQuantifierElimination §0.4, AlmostPeriodicityAndBohrSets §3.1 (headings exist with the subjects named); PressureLawsAndTaggedPacketsPartXI §3.8(a) (the Ruzsa inequality for combine, in the form quoted in Scope and ownership).

## Checks run

Dependency check:

    depcheck: 105 roadmaps, 474 edges, 0 problem(s)

Section check, on the README as it stands:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); ArithmeticTensorProductFormulaPartX (#8408 at 23f50cc)
    sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD, CYCLE, UNRESOLVED or HELD line. The second output is the evidence of R01: Part III is not among the roadmaps read.

## Adversarial pass

`Suggested.lean` declares nothing (one import, a module docstring, an empty namespace); the table has the README targets and the two declarations of the addition.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 decks, support | empty context; desk with one symbol | point(a) = mk(∅, ∅, a); support finite and nonempty because each desk has a nonempty finite symbol set (Part I §1.7) | true | none |
| 1.1 Checks | x on ℤ with support {0, 1} | support(x + flip x) = {−1, 0, 1} ≠ {0}; prod(x, x) has 4 points, the diagonal 2 | true | none |
| 1.2(a) ent(mk) = ent_c(f) | definition of ent_c in Part I §1.7 | Q_c(none, 0, exact(1, f)) on both sides | true | none |
| 1.2(b) FullAt rank | point(a), FullAt at every d; r = d | (r − d)·0 = 0; at r = d, 0, equal to the StartsGE law | true | none |
| 1.2(b) rank ≤ (r − d)·ent under StartsGE | route through Part IV 1.1(d), not (b) | (b) alone gives (r − d)·Σ e_i ≥ (r − d)·ent; (d) with u = t∘f shifted by −(r − d) ≤ reveals(s) gives (r − d)·ent_c(f); library `StartsGE.rank_le` uses `Q_add_le` | true | none |
| 1.2(c) data processing | x = 0; y = point(0), b = 0 | x = 0: equality, w·0; y = point: rank(φx, t) ≤ w·ent(x), the StartsGE bound | true, matches library `dpi` | none |
| 1.2(c) entropy form | starts reset to 0, t = exact(1, id), w = 1 | exact(1, id) additive (Part IV 1.1(o)), bounded by 0 + 1 | true, matches `Full.ent_dpi` | none |
| 1.2(e) | x = 0; z = x, b = 0, φ = id; z = x, w = flip x | x = 0: ent(φz + b) ≤ ent z + ent b; second: 2 ent(x) ≤ ent(x + x) + ent(x), so δ ≥ 0; third: ent(x) + ent(x + flip x) ≤ 2 ent(x + x) | true, matches `ruzsa_map` | none |
| 1.2(g) | p = prod(z, b); φ = id | σ(s, t) = (s, t − φ(s)) sends (X + U, φ(U) + V) to (X + U, V − φ(X)); with φ = id it is e(C) + e(A + B) ≤ e(A + C) + e(B − C), the manuscript's inequality (OAI26RHE p. 216) with x = C, p = (A, B) | true | none |
| Summary "hence δ ∈ [0, ent]" | (e) at z = x, b = 0; (e) at x = 0, φ = id | lower bound from the first, ent(x + x) ≤ 2 ent(x) from the second | true | none |
| 1.2(f) excess, fusion | coordinates of prod(x, x) + map(x, Δ); (φ ⊕ ψ)∘Δ | (X₁ + X₃, X₂ − X₃): (ent + δ) + (ent + 2δ) − 2 ent = 3δ; φ(a) − ψ(a) | true, matches `fusion_excess`, `FullAt.rank_fusion` | none |
| 1.2 Checks | point decks; ℤ/2 diagonal | δ(point a) = 0; point(2a, 0) vs point(a, a): 0 − 0; push(x, a ↦ 2a) = point(0) | true | none |
| 2.3(f)(i) | c ≠ 0; c = 0 in the point action | cut law of Part I §1.3 with halves {< c}, {> c}; at c = 0: 0 + 0 ≠ id | true | none |
| 2.3(f)(ii) | equivalent normals of two frames | e_V(e_U x) = e_U x by tandem, e_V e_(U′) = e_V e_(V′) e_(U′) = 0, so e_V x = e_U x | true | none |
| 2.3(f)(iv) | t ≠ 0 | site(tilt_(−l)(t)) = (t, ray(i, s)) = site(−tilt_l(−t)); site(−tilt_l(t)) = (−t, ray(i, s)) differs | true | none |
| 2.3(e) cap is a port | admissible sums | Tot(f, x), cut∘f = f give Tot(f, cut x), so cut x = x by uniqueness | true | none |
| 2.3 point action | c = 1, −1; rate | id, 0; under the ceiling (n, c) iff c ≥ 0; rate r needs −r ≥ 0 and r ≥ 0, so r = 0 | true | none |
| 2.4(c) rules | c = 0; n = 0; n = 3, a = 2, b = 0.9 | 2/e = 0.735759 ≤ 1; empty batch Win(0, ⊤); 3e^(−2) = 0.406006 ≤ e^(−0.9) = 0.406570, e^(1.1) = 3.004166 | true, matches library `Win`, `Get`, `Live` (32g in both clauses) | C02 |
| 2.5(a) choice lemma | complement of the set where p_i holds on F_i | if it were in 𝒰, counterexamples chosen there contradict the hypothesis | true | none |
| 2.5(b) standard partition | t = ∅; t = {1, 2} in the point action | identity alone; pieces id, 0, 0, 0 | true | none |
| 2.5(c) high cuts | sign + and −; equal signs | cut_n(ε) + cut_(−n)(−ε) = id; cut_n(d)∘cut_n(±ε) = cut_n(±ε) for ±ε ≤ d; equal signs give 2·id in the point action; library `offset` has the same sign rule | true | none |
| 2.5(c) uniqueness of Tot | F_i = row(t_i), p_i(k): g_i(k) = g′_i(k) | choice lemma gives agreement on all of row(t_i) at 𝒰-most i | true | none |
| 3.6(a)(ii) | ℤ/2 for W(A_w); A_w = 0 | (ℤ/2)^(n_K) ≠ 0 maps to 0; zero ring: 0 → 0 injective | true | none |
| 3.6(a)(iii) | constants | signal(c) = Σ_i c_i ⊗ b_i = 1 ⊗ c, tune(c) = c·1 | true | none |
| 3.6(a)(iv) | d > 0 | cut_h(−d) is the projection to {q₁ < −d}, zero by forwardness (Part I §1.5); cut_(−h)(d) = id − cut_h(−d) | true | none |
| 3.6(c) composition | frozen clause | station (w, f∘sym) of y has the radio of s; two applications | true, matches library `Station.post`, `Step.trans` | none |
| 3.7(a), (b) | t = 0, ±1, −10; g = 1; T → 0⁺ | fee 0.5, 0.853553, 0.146447, 0.002481; fee(−T) = 1/(2√(T² + 1)(√(T² + 1) + T)) ≤ 1/T for all T > 0 since the denominator is ≥ 2(1 + T); #Pad(e) = 5; e^(−32g)(g + 2) ≤ e^(−g) | true | none |
| 3.7(d) one play | N = ∅; N ≠ ∅ | Step(x, x, id, 0), empty scope; 0.9·#N·c < #N·c | true, matches `Console.lanes` | none |
| 3.7(e) ConsoleSupply | hypotheses in the library | `Console.supply` is under `[Angular P] [Grading P]`; `ConsoleSupply` in Transmission.lean under `[Laws P]` | true as stated | R02 (outline) |
| 4.8(b) Digits, DigitSupply | library `Digits`, `DigitSupply` | same fields and quantifier order (H, then D, then K; D′ depends on K) | true | none |
| 4.8 binary digits | H = 1, 2; w = 0; k = 34, 35 | κ₀ = 1.227947, D = 3.149042; κ₀ = 1.838200, D = 5.597494; weighted sum e^(Hκ₀)(2 + √2) at w = 0; 4.828427·2^(−k/2) < 0.0000271 first at k = 35 | true | none |
| 4.8(c) Layouts, validity | library `Supplies`, `Feed`, `Layout.Valid`, `Layouts` clause by clause | 13 clauses of validity and the order A, C, K, ϖ, B, D, soft, (m, L, a), g, R, U, w₀, v, b agree | true | none |
| 4.8 Checks | 3/4, 1/3; w = 1 in Supplies; L = 4 | 4·(3/4) = 3; b not inside b; tint (1, 1, 1, 1) and (1, 1, ϖ, ϖ) | true | none |
| 4.9(a), (c) | F = ℚ; library `GateStep`, `transmission`, `gates` | K → ℚ forces K = ℚ, not totally complex: vacuous; `transmission` concludes for every F, `GateStep` asks `IsGalois ℚ F` | true | none |
| Addition (i) | ℤ/2, X = Z fair, W = 0; X, Z, W uniform on G; relabelling | 2 log 2 against log 2 (fails without independence); 2 log abs(G) both sides; (XZ, Wφ(Z))·φ(XZ)⁻¹ in the second place gives Wφ(X)⁻¹ | true | none |
| Addition, triangle form | (Y, Z⁻¹, X) for (X, Z, W), φ = id | H(Y) + H(X·Z⁻¹) ≤ H(Y·Z⁻¹) + H(X·Y⁻¹) | true | none |
| Addition (ii) | ℤ/2, B = Y; Markov chain X → YX → Bφ(YX) | 2 log 2 against log 2; I(X; S) = H(S) − H(Bφ(Y)), I(X; V) = H(V) − H(Y), data processing gives the claim | true | none |
| Addition, Lean (both declarations) | binders against the unit | groups, φ : G →* G′, probability measure, measurable labels, X ⟂ (Z, W), resp. B ⟂ (Y, X) and Y ⟂ X, finite sets containing the values; the supplier's `labelEntropy` takes a `Fintype` target, which a `Finset` coerced to a type has | same generality as the unit | none |

## Headline theorems and padding

Headlines: the Ruzsa inequality for decks (1.2(e), with (f) and (g)); the germ stage (2.5(c)); the gate step from its premises (4.9(b)). None is statable at the pins: the pinned Tau Ceti has no scene, flow, desk or tripods datum (searched by object; its only "Flow" is a network flow), and Mathlib has only the germs and ultrafilters. The module docstring names each of the three and what it lacks. `Suggested.lean` has no declaration, so nothing is padding and there is no binder to compare.

## Verified sound

- Declarations read: 0 in `Suggested.lean`, 2 in the addition. Targets read: 9 sections with 41 lettered clauses, and the unit of the addition. Checks tested: 33 (30 of the README, 3 of the addition), every numerical value recomputed.
- Locators verified: 22 of OAI26RHE (3.4.26.1 p. 214; Definition 3.92 and Example 3.93 p. 215, the inequality with (A, B) independent of C p. 216; 3.6 and 3.6.1 p. 242; 3.6.3 and Definitions 3.113, 3.114 p. 244; Definition 3.115 and the ultrapower along N p. 245; 3.6.4 with the [ERH] comparison, Definition 3.117, Lemma 3.118 p. 246; Lemmas 3.121, 3.122 pp. 250, 251; Definitions 3.123, 3.124 pp. 252, 253; 3.6.6, 3.6.7 p. 255; 3.6.8 p. 257; Lemma 3.130 p. 264; 3.6.14, 3.6.15, 3.6.16 pp. 278, 280, 282), 2 of Tao10 (Theorem 1.10 (16) p. 5; its proof pp. 8–9), and 13 files of OAI26lib opened with the declarations named above.
- Sibling citations checked: 13 rows of the table, and 5 outside the needs lines.
- Mathlib names at the pin: `Filter.Germ.const_inj` (asks `NeBot`), `Filter.Germ.LiftPred`, `Ultrafilter.of`, `Ultrafilter.of_le`, `Ultrafilter.eventually_or`, `IsIntegralClosure.isLocalization`, `isLocalizedModule_iff_isBaseChange`, `IsLocalizedModule.eq_zero_iff`, `NumberField.RingOfIntegers.basis`, `NumberField.IsTotallyComplex`, each in the file the README names; `Filter.Germ` has `instCommRing` and `instModule` and no algebra instance, as the supplier contracts say.
- Ownership: decks, stages, watches, games, consoles, Digits, Layouts, GateStep and Transmission are stated by no roadmap on main or at an open head other than this one; PressureLawsAndTaggedPacketsPartXI §3.8(a) is the special case the README says it is. The addition is stated by neither pinned library (no entropy inequality for sums or products of labels in a group) nor by EntropyAndSourceCoding on main, whose Layer 1 ends at 1.3; 1.4 is its next free id there.
- Policy: no pull-request number, machine path, `set_option`, `lemma` or line-number locator in the README, the Lean file or the addition; the pull request changes only this package's folder.
- Filed text: 9 sections compared, with the scope paragraphs and the addition; departures: R02.

## Not verifiable

- Elaboration of `Suggested.lean` and of the addition's declarations: no Lean command is allowed in this pass; the package's report says both elaborate.
- PressureLawsAndTaggedPacketsPartIV 1.1 could be read only as a design on the board, not as a roadmap text.
- The bullet on import closures in "Comparison with the manuscript": the direct imports of Gates.lean and Transmission.lean were read; the closures were not recomputed.
- The consumer lines for PressureLawsAndTaggedPacketsPartVI (a design on the board) were not checked; those for Part IX were (it cites 2.3, 2.4 and 4.8 with the clauses listed).
- The licence statement of the openai/math repository was taken from the manifest; the LICENSE file was not opened.

## Source issues

- none

## For the human reviewers

- R02: the triages of Parts V, VI and X agreed to move seven filed claims of §§6–7 to Part X, which has no roadmap text yet; restoring them here or accepting the move is a decision on the filed text (board issue 40909).
- 1.2(g), the Ruzsa inequality for a joint deck, is in neither formal development; its counterpart is the manuscript's inequality after Example 3.93 (OAI26RHE p. 216), and its route is written in the README (checked above).
- Licence: the manifest records openai/math as Apache-2.0 at commit 25d68c0 with licence class author-page; the README keeps the library's names for its predicates (Deck, Stage, Watch, Game, Console, Digits, Layouts, GateStep) by design.
- The addition's unit cites Tao's paper in full because the board form of an addition has no place for the supplier's References entry; the port adds that entry and the consumer line.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "af66cb5730be0ad509e428476f0951c8dcabc5d8", "job": "RT-PressureLawsAndTaggedPacketsPartV~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
