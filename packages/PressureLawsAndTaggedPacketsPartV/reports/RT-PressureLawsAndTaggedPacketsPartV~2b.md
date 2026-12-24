<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44112#issuecomment-8017629084 -->
Red team round 2 pass b (claude) of 45c8bf9

Verdict: needs_changes

**Source independence:** 7 passages compared with 3 sources (OAI26RHE, OAI26lib, Tao10), none shared; largest share OAI26lib, the Locators line of 9 of 9 sections (about 270 declaration names, against 23 numbered locators of OAI26RHE and 2 of Tao10); contents compared with the folder order of OAI26lib and with the section order of OAI26RHE 3.4.26.1 and 3.6.1–3.6.16: independent (Layers 1–4 against 3.4.26.1; 3.6.3; 3.6.6–3.6.8; 3.6.4, 3.6.5 and 3.6.14–3.6.16 is not a run in order, and the needs of 3.6 on 2.3–2.5, of 3.7 on 3.6 and of 4.9 on 3.7 and 4.8 force the order).

**Research link:** the gate step is an input of the formal proofs of the OpenAI collection on zeros of elliptic L-functions, ranks and Tate–Shafarevich groups (OAI26RHE, 2026; README Summary); 1.2(e) is the flow counterpart of Ruzsa's triangle inequality for Shannon entropy (Tao 2010, Theorem 1.10, read here).

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for the three headlines, which openai/math carries (Flow/Rank.lean `ruzsa_map`, Sharp/Gate/Microscope.lean, Sharp/Gates.lean `gates`, each opened); field: mathematics (number theory); no cited author matches the pull request's author.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The citation of PressureLawsAndTaggedPacketsPartIV on the needs line of 1.2 and in the Dependencies of Layer 1 carries no section sign, so the tools read "1.1" as this roadmap's own section and check nothing against Part IV, which can now be read

   Re-raised: F01 (of the repair report of the package review, its half on PressureLawsAndTaggedPacketsPartIV)

   A reader is not misled, but the merge order and the section check are built from these lines, and an id after a roadmap's name with no sign is read as a section of this roadmap whenever it has one of that number. This roadmap has a 1.1, so the edge from 1.2 to the consequences of the flow laws is checked against nothing: a renumbering in Part IV would pass unseen.

   The repair of the package review declined this with the reason that Part IV was a board text with no roadmap pull request, so the signed id could not resolve; it said itself that the citation takes its sign once Part IV is a roadmap pull request. Round 1 left it settled for that reason. The reason no longer holds: PressureLawsAndTaggedPacketsPartIV is now an open roadmap pull request (head 3406cbf), earlier than this roadmap in the merge order, and its README has the heading "1.1 Consequences of the flow laws". I opened it: it defines tests bounded by d, shifted tests and additive tests, and states clauses (o) and (a)–(f), among them the growth bound for u below an exact read in (d), the triangular law for additive tests with its equality case for a test bounded below the starts of the second block in (e), and the calculus of ent in (f): what 1.2 uses.

   The section check on the README as it stands does not list Part IV among the roadmaps it reads (first output under "Checks run"). On a scratch copy in which only "PressureLawsAndTaggedPacketsPartIV 1.1" was replaced by "PressureLawsAndTaggedPacketsPartIV §1.1", it reads Part IV at its head and reports nothing (second output).

   The repair: on the needs line of 1.2 (line 116) and in the Dependencies of Layer 1 (line 138) write `PressureLawsAndTaggedPacketsPartIV §1.1`. Nothing else changes; the Conventions and the routes already write the sign.

**Summary.** One finding (S01, P2), two small corrections and one format note. Every finding, correction and note of round 1 is repaired at this head, and the repairs introduced no false statement: the seven restored claims of 3.6 and 3.7 and the outline of the console supply were recomputed and compared with the formal library declaration by declaration. The one finding is a supplier citation the tools cannot read; its earlier reason for standing has lapsed, because the supplier is now an open roadmap pull request.

Source independence: 7 passages compared with 3 sources (OAI26RHE, OAI26lib, Tao10), none shared; largest share OAI26lib, the Locators line of 9 of 9 sections (about 270 declaration names, against 23 numbered locators of OAI26RHE and 2 of Tao10); contents compared with the folder order of OAI26lib and with the section order of OAI26RHE 3.4.26.1 and 3.6.1–3.6.16: independent (Layers 1–4 against 3.4.26.1; 3.6.3; 3.6.6–3.6.8; 3.6.4, 3.6.5 and 3.6.14–3.6.16 is not a run in order, and the needs of 3.6 on 2.3–2.5, of 3.7 on 3.6 and of 4.9 on 3.7 and 4.8 force the order).

Research link: the gate step is an input of the formal proofs of the OpenAI collection on zeros of elliptic L-functions, ranks and Tate–Shafarevich groups (OAI26RHE, 2026; README Summary); 1.2(e) is the flow counterpart of Ruzsa's triangle inequality for Shannon entropy (Tao 2010, Theorem 1.10, read here).

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for the three headlines, which openai/math carries (Flow/Rank.lean `ruzsa_map`, Sharp/Gate/Microscope.lean, Sharp/Gates.lean `gates`, each opened); field: mathematics (number theory); no cited author matches the pull request's author.

## The earlier findings, at this head

| Earlier remark | State | Witness at this head |
| --- | --- | --- |
| Pass a F01 and pass b F02 (P2): seven claims of the filed §§6–7 and the outline of the console supply were not stated | repaired | 3.6(a) now has claims (v) "the still functions of η form a K-subalgebra", (vi) "frozen for η if and only if it is still", (vii) "for the trivial hue, a map f : α → β is frozen if and only if w vanishes on f" (line 268–270); 3.6(c) ends "under Probing … Step(x, y, prev, c) gives Upgrade(x, y, prev, c)" (line 274); 3.7(a) has "A barrier gives slopes" (line 301); 3.7(b) has the split and ground moves with their costs and offsets (lines 305–306); the route of 3.7(e) has the four steps (lines 322–326). Scope and ownership leaves only the proofs to the tenth part (line 457). Each was compared with the library (table below). |
| Pass b F01 (P2): the citations of PressureLawsAndTaggedPacketsPartIII carried no section sign | repaired | needs line of 4.8: "PressureLawsAndTaggedPacketsPartIII §4.10" (line 369); needs line of 4.9: "PressureLawsAndTaggedPacketsPartIII §§3.7 and 4.10" (line 402); Dependencies of Layer 4 the same (line 418). The section check now reads that roadmap at its head (output below). |
| Pass a C01: the consumer line for the twelfth part | repaired | "takes Engines(P, C) (PressureLawsAndTaggedPackets §2.10) as a hypothesis and names the gate step of 4.9 as its source" (line 439); that roadmap's head says the gate step is stated in this roadmap and proved in the tenth part. |
| Pass b C01: "the route of the Shannon proof" | repaired | "(e) and (g) follow the route written for the Shannon form in EntropyAndSourceCoding §1.4" (line 122). |
| Pass b C02: the axes of a game | repaired | 2.4 opens "Let K be a field and J a set of axes; the stages of the watches below carry tripods data on J" (line 188). |
| Pass a N01, pass b N01: "the texts filed" | repaired | "The family numbers the sections of this roadmap §1–§9"; column "In the family" (lines 21–23). |
| Pass a C02, pass b N02: two additions take the id 1.4 | stands, no edit possible here | see N01 below. |

No repair introduced an error. Two things the repair added were checked with particular care: the new supplier PressureLawsAndTaggedPacketsPartXI §1.2 (earlier in the merge order, needs nothing of this roadmap, states both lemmas used), and the new Checks of 3.6 and 3.7 (recomputed below).

## C01 — The paragraph on the Ruzsa inequality of the eleventh part does not say that the twelfth part states the same inequality

Scope and ownership (line 461) records that PressureLawsAndTaggedPacketsPartXI §3.8(a) states the Ruzsa inequality for its combine(x, X, y, Y) and that it is a case of the first corollary of 1.2(e). PressureLawsAndTaggedPacketsPartXII §0.8(a), also earlier in the merge order, states the same inequality in the same form (H_y(Y) + combine(x, X, z, Z) ≤ combine(x, X, y, Y) + combine(y, −Y, z, Z)), and says its subject is that of this roadmap. A reader who compares owners finds one of the two special cases unaccounted for. One clause would do: "and PressureLawsAndTaggedPacketsPartXII §0.8(a) states it in the same form".

## C02 — The route of 1.2(a)–(b) names clauses (a)–(c) and (f) of the flow calculus, but one law of (b) needs clause (d)

The route of (a)–(b) (line 109) cites PressureLawsAndTaggedPacketsPartIV §1.1, clauses (a)–(c) and (f), and its list of "the laws used" has no growth bound. The law "rank(x, v, t) ≤ (r − d)·ent(x) for t bounded by r ≥ d" under StartsGE(x, d) (line 83) does not follow from those: clause (b) gives only (r − d)·Σ_i e_i, which exceeds (r − d)·ent(x) when the signal is not injective (a constant signal on a desk with e > 0 has ent = 0). It follows from the third statement of clause (d) at t = 0 and u = t∘f, shifted back by r − d below the reveals, which gives (r − d)·ent_c(f). Add "(d)" to the clauses named, and the growth bound to the list; the status of (b) is T2 and stays.

## N01 — Two additions take the id 1.4 in EntropyAndSourceCoding

The open pull request that adds EntropyProfilesAndGaussianModels adds "1.4 The equality case of relabelling" to Layer 1 of EntropyAndSourceCoding, and this package adds "1.4 Entropy of products of independent labels in groups" to the same layer: the second to merge renumbers its addition and its citations.

## Supplier citations of the sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.7 | yes, open head 4300cfd | yes: flows, contexts, Q, ent_c, reveals, Dom | |
| 1.2 | PressureLawsAndTaggedPackets §§1.6, 1.7 and 1.8 | yes, open head | yes: reads, tests, exact reads, ≤; the flow laws | |
| 1.2 | PressureLawsAndTaggedPacketsPartIV 1.1 | yes, open head 3406cbf | yes: bounded, shifted, additive tests; clauses (a)–(f) with the growth bound in (d) and the triangular law with its equality case in (e) | S01: unsigned |
| 2.3 | PressureLawsAndTaggedPackets §§1.1 and 1.3 | yes, open head | yes: cells (M_F and ∅ are cells; a cut of a set containing 0 needs c ≠ 0); the six laws of a signal model | |
| 2.3 | ArithmeticTensorProductFormulaPartX §4.3 | yes, open head 23f50cc | yes: "4.3 Tripods data" | |
| 3.6 | PressureLawsAndTaggedPackets §§1.4, 1.5, 1.7, 1.9, 2.2 and 2.9 | yes, open head | yes: forward ("proj = 0 on every cell inside {q₁ < a}, a < 0"); Carries on horizontally bounded cells, reflexive and transitive; Probing has each desk Sound at x_v, and Sound asks forward; Upgrade with its four ledger clauses and "Vanish_z(prev ∘ f) gives Vanish_z(f) whenever Carries(y, id; z, f)" | §2.9 new in round 1 |
| 3.6 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes, open head 820666f | yes: (d) vanishing on a world (every frame, every positive cell, every l : β → A_inf); (d)(ii) finite interpolation over a field; (d)(iii) separation for a forward world on a finite α. Its needs are its own §0.15 and the first part: no edge back to this roadmap | new in round 1 |
| 3.7 | PressureLawsAndTaggedPackets §§1.5, 1.9, 2.3 and 2.4 | yes, open head | yes: Grading's desk with e = log#α and ht = 0 and its merge clause; Angular's flank clause with flankFee(n) = (1 + n₁/‖n‖)/2, rangeLog f and the wall on horizontally bounded cells with ⟨n, q⟩ ≥ c > 0 | |
| 4.8 | PressureLawsAndTaggedPackets §§1.4, 1.5, 2.9 and 2.10 | yes, open head | yes: Scale, Fit, Cube; designs, Good | |
| 4.8 | PressureLawsAndTaggedPacketsPartIII §4.10 | yes, open head bc161b8 | yes: "4.10 Layer structures and Local", strictness "x ∈ L_n and x² ∈ L_(2n+1) imply x ∈ L_(n+1)" | signed in round 1 |
| 4.9 | PressureLawsAndTaggedPackets §§2.1, 2.5 and 2.10 | yes, open head | yes: the tag rule; Laws; Engines(P, C) | |
| 4.9 | PressureLawsAndTaggedPacketsPartIII §§3.7 and 4.10 | yes, open head bc161b8 | yes: "3.7 Witt prisms" with the clauses fine and local fractions (a·x = b, abs(v(a)) = 1); Local | signed in round 1 |
| EntropyAndSourceCoding 1.4 (the addition) | its own 1.1 | yes, main | yes: relabelling, conditioning on more reduces entropy, conditional entropy as an average | |
| EntropyAndSourceCoding 1.4 (the addition) | ProbabilisticAndMetricNumberTheory §5.1a and §5.2 | yes, main | yes: the chain rule; "Mutual information is nonnegative" stands under the heading 5.2 | the form the supplier's own 1.3 uses |

## Checks run

Dependency check:

    depcheck: 108 roadmaps, 495 edges, 0 problem(s)

Section check, on the README as it stands:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); ArithmeticTensorProductFormulaPartX (#8408 at 23f50cc); PressureLawsAndTaggedPacketsPartXI (#8338 at 820666f); PressureLawsAndTaggedPacketsPartIII (#8415 at bc161b8)
    sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Section check, on a scratch copy with the two citations of S01 signed:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 3406cbf); ArithmeticTensorProductFormulaPartX (#8408 at 23f50cc); PressureLawsAndTaggedPacketsPartXI (#8338 at 820666f); PressureLawsAndTaggedPacketsPartIII (#8415 at bc161b8)
    sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD, CYCLE, UNRESOLVED, HELD or `moved:` line. The first section output is the evidence of S01: Part IV is not among the roadmaps read.

## Adversarial pass

`Suggested.lean` declares nothing (one import, a module docstring, an empty namespace), so the table has the README targets and the two declarations of the addition. Rows for the text that round 1 changed come first.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 3.6(a)(v), 1 is still | a point (i, r), r > 0 | s_i(1) fixed by cut_h(r/2) = e_{q₁<r/2} (unit law, 0 in the half-space, r/2 ≠ 0) and by cut_(−h)(−r/2) = e_{q₁>r/2} (Ge(r), −r/2 > −r); composite e_∅ = 0, so s_i(1) = 0 ∈ η | true; library `still` is a `Subalgebra K (α → K)` | none |
| 3.6(a)(vi) | α = {a, b}: still = constants; still = everything | constants: (a, b) blind, frozen = constants = still; everything: no blind pair with a ≠ b, all maps frozen = still | true both ways; library `frozen_tune` | none |
| 3.6(a)(vii) | f constant; coding through O_K | constant: frozen, and proj_U(c) = c·e_U(1) = 0 on a positive cell (0 ∉ U); enc injective on f(α) keeps both sides | true; library `frozen_vanish` (Frozen at the zero hue ⟺ `w.Vanish`) | none |
| 3.6(c), a step is an upgrade | z with Carries(y, id; z, f), Vanish_z(prev∘f); prev = id | station (z_v, f) of y from the home station of z; (vii) twice around the last clause of the step; prev = id: trivial | true; library `Step.upgrade` has the same three moves | none |
| 3.7(a), sign of the marker | slice at rate r under the ceiling (tilt_l(t), 0) | t·q₁ + q₂ ≤ 0 at q₁ = r gives q₂ ≤ −t·r, which is cap(tilt_l(0), −t·r) = Mark(l, t·r); Mark(l, −t·r) would ask q₂ ≤ t·r | true; library `Barrier.mark` has `t*r` | none |
| 3.7(a), the strip | r = 0, r = −2, b > 0 | V = {abs(q₁) < abs(r) + 1}: bounds abs(r) + 1 > r and > −r, nonzero, so both half-spaces are cells; {⟨(t,1),q⟩ > b} ∩ V horizontally bounded with ⟨(t,1),q⟩ ≥ b | true; library `wall_slice` takes d = abs(r) + 1 | none |
| 3.7(b) compact, cost | g = 1; T → 0⁺ | fee(−T) = 1/(2√(T²+1)(√(T²+1)+T)) ≤ 1/2 and ≤ 1/T; #Pad(e) = 5; e^(−32)(1 + 2) = 3.8·10^(−14) ≤ e^(−1) | true | none |
| 3.7(b) split, cost | g = 1, t = 0; general bound | total = price₈·(fee(t+δ) + fee(−t+δ) − 1) + fee(−t+δ)·Δ ≤ δ·price₈ + Δ; fee′(t) = (t²+1)^(−3/2)/2 ≤ 1/2; Δ ≤ 2(e^g + 1)/e^(8g) ≤ 4e^(−7g); at g = 1: log 5961 = 8.692994, log 5967 = 8.694000, cost 0.000503, bound 0.003648 ≤ 0.367879 | true | none |
| 3.7(b) split, frozen clause | δ = 0 | slopes t + δ and −t + δ need −(−t + δ) < t + δ, i.e. δ > 0; pr₁ + d = u + f(a) − u = f(a), a function of pr₂ | true; library `Step.split` calls `frozen_split` with the same data | none |
| 3.7(b) ground | 42 lines on seven axes | costs c/2 + c/4 + … ≤ c; barrier with f = id at −T; at rate 0, Mark(l, t_l·0) = Mark(l, 0): rooted | true; library `Step.ground` | none |
| 3.7(e) outline, sizes and seats | g = 1; r(i) = seat_c(i, 0) | u of size 8 ≤ 32; χ − u of size log(e + e^8) = 8.0009 ≤ 32; room_c(i) ⊆ {prev(i)} × ℕ gives base∘r = prev; Step(x, z, prev, a) then Step(z, y, id, b − a), b − a > 0 | true | none |
| Check "frozen maps grow with the hue" | η = {0} ⊆ η′ | still({0}) ⊆ still(η′), blind(η′) ⊆ blind({0}), frozen({0}) ⊆ frozen(η′) | true | none |
| 1.2(b), rank ≤ (r − d)·ent under StartsGE | constant signal on a desk with e > 0 | clause (b) of the flow calculus gives (r − d)·e > 0 = (r − d)·ent; clause (d) gives the stated bound | statement true, route cites too little | C02 |
| 1.2(e), (f) | x = 0; z = x, w = flip x; point decks | x = 0: ent(φz + b) ≤ ent z + ent b; ent(x) + ent(x + flip x) ≤ 2·ent(x + x), so ent(x + flip x) ≤ ent(x) + 2δ; excess: coordinates x + x and x + flip x, (ent + δ) + (ent + 2δ) − 2·ent = 3δ; δ(point) = 0 | true | none |
| 1.2(g) | p = prod(z, b); φ = id | σ(s, t) = (s, t − φ(s)) sends (X + U, φ(U) + V) to (X + U, V − φ(X)); φ = id, x = C, p = (A, B): e(C) + e(A + B) ≤ e(A + C) + e(B − C), the manuscript's inequality (OAI26RHE line 11061) | true | none |
| 2.3 point action, 2.5 partitions | c = ±1; t = {1, 2}; equal offsets | cut_n(1) = id, cut_n(−1) = 0; under the ceiling (n, c) iff c ≥ 0, so rate 0 only; pieces id, 0, 0, 0; equal offsets give id + id = 2·id | true | none |
| 2.3(b), e^W extended by 0 off cells | M_G, ∅, half-spaces | M_G and ∅ are cells by the definition of the first part, half-spaces with c ≠ 0 are cuts of M_G: every law names cells only | true | none |
| 2.4(c) | c = 0; n = 3, a = 2, b = 0.9; n = 0 | 2/e = 0.7358 ≤ 1; 3e^(−2) = 0.40601 ≤ e^(−0.9) = 0.40657; empty family Win(0, ⊤) | true | none |
| 4.8 binary digits | H = 1, 2; w = 0; k = 35 | κ₀ = 1.2279, D = 3.1490; κ₀ = 1.8382, D = 5.5975; w = 0: k = 1, sum e^(Hκ₀)(2 + √2); 4.8284·2^(−k/2) < 2.71·10^(−5) first at k = 35 | true | none |
| 4.9 Checks | F = ℚ | a ring map K → ℚ forces K = ℚ, not totally complex: Engines vacuous | true | none |
| Addition (i) | ℤ/2, X = Z fair, W = 0; relabelling in a non-abelian group | 2 log 2 against log 2 without independence; W·φ(Z)·φ(X·Z)⁻¹ = W·φ(Z)·φ(Z)⁻¹·φ(X)⁻¹ = W·φ(X)⁻¹, the order of the factors is right | true | none |
| Addition (ii) | ℤ/2, B = Y | 2 log 2 against log 2; H(X ∣ S) ≥ H(X ∣ S, B, V) = H(X ∣ B, V) = H(X ∣ V) | true | none |
| Addition, Lean (both) | finiteness of Z, W, B from the four finite sets | X and X·Z finite-valued give Z; W·φ(Z) and Z give W; Y·X and Y give X; B·φ(Y) and Y give B: the hypotheses on four labels cover all | same generality as the unit | none |

## Headline theorems and padding

Headlines: the Ruzsa inequality for decks (1.2(e), with (f) and (g)); the germ stage (2.5(c)); the gate step from its premises (4.9(b)). None is statable at the pins (no flow, scene, desk or tripods datum in either pinned library); the module docstring names each and what it lacks. The file has no declaration, so nothing is padding.

## Verified sound

- Declarations read: 0 in `Suggested.lean`, 2 in the addition. Targets read: 9 sections with their lettered clauses, and the unit of the addition. Checks tested: 35 (32 of the README, 3 of the addition).
- Locators verified: 23 of OAI26RHE, each at the printed page the README gives (3.4.26.1 p. 214; Definition 3.92 p. 215; the inequality p. 216; 3.6.1 p. 242; 3.6.3, Definitions 3.113 and 3.114 p. 244; Definition 3.115 p. 245; 3.6.4, Definition 3.117, Lemma 3.118 p. 246; 3.6.5 and Lemma 3.121 p. 250; Lemma 3.122 p. 251; Definitions 3.123, 3.124 pp. 252, 253; 3.6.6, 3.6.7 p. 255; 3.6.8 p. 257; Lemma 3.130 p. 264; 3.6.14, 3.6.15, 3.6.16 pp. 278, 280, 282); 2 of Tao10 (Theorem 1.10 (16) p. 5; its proof pp. 8–9, by submodularity); 5 files of OAI26lib opened for the restored claims (Sharp/Test/Station.lean, Sharp/Test/Frozen.lean, Sharp/Realize/Moves.lean, Sharp/Realize/Barrier.lean, Sharp/Test/Console.lean), with `Station`, `Step`, `Step.upgrade`, `still`, `frozen_tune`, `frozen_split`, `frozen_vanish`, `Step.compact`, `Step.split`, `Step.ground`, `wall_slice`, `Barrier.mark`, `Barrier.slope`, `Console`, `Games`.
- Sibling citations checked: 14 rows of the table; the consumer lines against the heads of the sixth, ninth and twelfth parts (each cites the sections named).
- Mathlib names at the pin: `Filter.Germ.const_inj` (asks `NeBot`), `Ultrafilter.of_le`, `Ultrafilter.eventually_or`, `IsIntegralClosure.isLocalization`, `isLocalizedModule_iff_isBaseChange`, `IsLocalizedModule.eq_zero_iff`, each in the file the README names.
- Ownership: the tenth, seventh and eighth parts, to which the README leaves proofs, are packages on the board. The restored claims are stated by no roadmap on main and at no open head. The addition: Layer 1 of EntropyAndSourceCoding on main ends at 1.3, a `###` heading, and the unit follows the form of 1.3 (a "Prove" statement, Route, Checks, needs line); it carries no record line and no gap.
- Policy: no pull-request number, machine path, `set_option`, `lemma` declaration, gap or line-number locator in the README, the Lean file or the addition; the pull request changes only this package's folder.
- Filed text: 9 sections compared, with the scope paragraphs and the addition; departures: none.

## Not verifiable

- Elaboration of `Suggested.lean` and of the addition's declarations: no Lean command is allowed in this pass; the repair report says both elaborate.
- The four lemmas of the calculus on one stage that the T2 outlines of 3.6 and 3.7 name by library file (`Stage.Hue.closed`, `Port.Stable.on_iff`, `Rate.untilt`, `matches_split`): the first was read; the statements of the other three were taken from their uses in the files opened.
- The bullet on import closures in "Comparison with the manuscript" was not recomputed.

## Source issues

- none

## For the human reviewers

- S01 re-raises a finding an earlier repair marked not actionable; its reason (Part IV had no roadmap pull request) has lapsed, and the repair is two section signs. Parking is not needed unless the maintainers want the unsigned form kept.
- The restored T2 claims of 3.6 and 3.7 rest on four lemmas located in the library and stated by the sixth part, which is later in the merge order; whether they stay here or move to the tenth part is the maintainers' decision on the filed text (board issue 40909).
- 1.2(g) is in neither formal development; its counterpart is the manuscript's inequality after Example 3.93 (OAI26RHE p. 216), and its route is written in the README (checked above).
- Licence: the manifest records openai/math as Apache-2.0 at commit 25d68c0 with licence class author-page; the LICENSE file was not opened.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "45c8bf9a7c0c1159b52ae041a764c4bd98e77476", "job": "RT-PressureLawsAndTaggedPacketsPartV~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
