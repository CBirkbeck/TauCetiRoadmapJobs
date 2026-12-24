<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44112#issuecomment-8013960073 -->
Red team round 1 pass a (claude) of af66cb5

Verdict: needs_changes

**Source independence:** 11 passages compared with 3 sources, none shared (longest common run 6 words, a standard phrase); largest share OAI26lib, about 70 of about 105 locators; contents compared with the folder tree of OAI26lib and the table of contents of OAI26RHE: independent (Layers 1–4 against 3.4.26.1; 3.6.3; 3.6.6–3.6.8; 3.6.4, 3.6.5 and 3.6.14–3.6.16 is not a run in order, and the order is forced by the needs of 3.6 on 2.3–2.5, of 3.7 on 3.6 and of 4.9 on 3.7 and 4.8).

**Research link:** Layers 2–4 state the gate step of the packet calculus of OpenAI (2026), sections 3.6.3–3.6.8, and of its Lean library, which the collection's proofs on zeros of elliptic L-functions use; 1.2(e) is the flow counterpart of Ruzsa's triangle inequality for Shannon entropy (Tao 2010, Theorem 1.10). Rests on the README and on both texts as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the three headlines are carried by the OpenAI collection (github.com/openai/math, unrefereed), which meets the tests of published mathematics, personal mathematics (the source's author is OpenAI; no name matches the pull request's author) and importance. Field: mathematics. Tao10, compared only: Combin. Probab. Comput. 19 (2010), read in arXiv v5.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Seven claims of the filed §§6–7, and the outline of the proof of console supply, are stated in no text: the README leaves them to a roadmap that has only a triage

   A reader who needs the realisation of the gate calculus on desks finds the definitions here and the claims nowhere, and the filed text (board issue 40909, §§6 and 7) files them as statements of this part with status T2. They are:

   - §6(a): the still functions of a hue form a K-subalgebra; a K-valued map is frozen exactly when it is still; for the trivial hue, f is frozen exactly when the radio's world vanishes on f;
   - §6(c): under Probing a step is an upgrade;
   - §7(a): a barrier gives Slope(l, t, tune(g ∘ f ∘ sym)) at every station, for every g : β → K;
   - §7(b): the split move (for f : α → Pad(e^g) and t ∈ ℝ, a desk y on Pad(e^(8g)) × α with Step(x, y, pr₂, e^(−g)), Barrier(y, l, t + e^(−32g), pr₁) and Barrier(y, −l, −t + e^(−32g), (u, a) ↦ f(a) − u)) and the ground move;
   - §7(e): the route (T2) of console supply: the machine game on α × ℕ is live, and one play followed by the ground move gives the console.

   How I know: the last bullet of "It leaves" under Scope and ownership (line 437) lists exactly these and assigns them to PressureLawsAndTaggedPacketsPartX; 3.6 and 3.7 do not state them (3.7(b), line 296, describes the split and ground moves in a parenthesis without their statements) and no other section states them. PressureLawsAndTaggedPacketsPartX has, on the board, a triage and its filed text only: no design and no README, so no text states these claims with hypotheses. Two consequences inside this README: 3.7(e) carries the status T2, which the Conventions (line 20) define as "the route is an outline naming the steps in order", and no outline of it is written; and the outline of Transmission after 4.9 (step 3, "hence on every radio at 2 a decoder and a hue whose frozen maps are the quiet ones") uses the criterion for frozen maps that no section states.

   The reason given for the move is that the routes rest on lemmas of later parts (the expansion of a product over slices and the separation of slopes, of the stage calculus; ports stable under the cell projections, of the tests). The filed text answers that itself: it files the claims with status T2 and says the lemmas are "located and not stated". A T2 statement with its outline and the library's files (Sharp/Test/Frozen.lean, Sharp/Test/Slots.lean, Sharp/Gate/Form.lean, Sharp/Gate/Boxes.lean, Sharp/Gate/Rates.lean, Sharp/Realize/Moves.lean, Sharp/Realize/Barrier.lean, Sharp/Realize/Console.lean) needs no `*Needs:*` edge to a later roadmap, so no cycle arises.

   Smallest repair: state the seven claims in 3.6(a), 3.6(c), 3.7(a) and 3.7(b) with their filed hypotheses and status T2, each with the outline the filed text gives and the library files of the lemmas it uses, and write the filed outline of console supply under 3.7(e); then delete the corresponding bullet of "It leaves". If the maintainers hold that the move to PressureLawsAndTaggedPacketsPartX stands, that is their decision to record (see the last section); the text as it is does not carry these filed statements.

**Summary.** One finding (R01, P2, fidelity to the filed text), two small corrections and one format note. No statement of the README, of the supplier addition or of `Suggested.lean` was found false: every clause that could be recomputed was recomputed (table below), and the statements of Layers 1, 2 and 4 and of 3.7(d) were compared with the library's declarations at the cited files.

## C01 — The consumer line "PressureLawsAndTaggedPacketsPartXII uses 4.9" is not borne out by that roadmap

Under Downstream consumers (line 420) the README says that PressureLawsAndTaggedPacketsPartXII uses 4.9. At the head of its open pull request, that README does not name this roadmap, GateStep, the gate step or Engines anywhere; it takes SeedGate(D) of PressureLawsAndTaggedPackets §2.9 as a hypothesis (its lines 11, 523 and 527). A reader looking for the use of 4.9 there finds none.

Would the line say what is the case: that PressureLawsAndTaggedPacketsPartXII takes the seed gate as a hypothesis, which 4.9 supplies through Engines (PressureLawsAndTaggedPackets §2.10); or be removed, as the line for PressureLawsAndTaggedPacketsPartXI was.

## C02 — Two texts add a section 1.4 to Layer 1 of EntropyAndSourceCoding

The unit of this package (`additions/entropy-products-independent-labels.md`) carries the id 1.4, the next free one on main, where Layer 1 ends at 1.3. The open pull request that adds EntropyProfilesAndGaussianModels also adds `### 1.4 The equality case of relabelling` to the same layer of EntropyAndSourceCoding (read at its head). The second to merge renumbers its addition and its citations; here those are the five citations of EntropyAndSourceCoding §1.4 in the README (lines 118, 122, 439, 445 and 485) and the note of Tao10 in `sources.toml`.

## N01 — Two phrases of the Conventions speak of the board's filing

"The texts filed for the parts of the family number the sections of this roadmap §1–§9" and the column head "Filed as" (lines 21–23) name a process a reader of the roadmap repository cannot see. The table is useful; "Numbered §1–§9 in the family's other parts" would say the same without the filing.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a) support finite, nonempty, well defined | empty context; dropping a factor | Ω_∅ is one point, so support(point a) = {a}; desks have nonempty finite symbol sets (PressureLawsAndTaggedPackets §1.7), so range(f ∘ pr₁) = range f | true | none |
| 1.1 Check, second generator | c nonempty, constant signal | (∅ × c, (∅, s), const ∘ pr₁) drops to (∅, ∅, const a), and ∅ × c reindexes to c; reindexing keeps #I_c | true | none |
| 1.1(c), Checks on ℤ | support {0, 1} | {0, 1} + {0, −1} = {−1, 0, 1} ≠ {0}; prod has 4 points, diagonal 2 | true | none |
| 1.2(b) FullAt rank | s = d, s′ = r in the reveal law of §1.8, t = 0; point deck | Q(v, d, reveals(r)) = 0 + (r − d)Σe(desk_i); ent = Σe(desk_i) (d = 0, r = 1, v = none); point: 0 = (r − d)·0 | true, independent of v | none |
| 1.2(c) second inequality | u = 0, z = map(z′, inl) | map(x, inl) + map(z′, inl) = map(x + z′, inl); t ∘ pr₁ ∘ inl = t | true for additive t (library: rank_le_add asks additivity, as the sentence does) | none |
| 1.2(c) entropy form | starts reset to 0, t = exact(1, id), w = 1 | bounded by d + w = 1; exact(1, id) additive | true | none |
| 1.2(e) | x = 0; z = x, φ = id, b = 0; φ = 0 | x = 0: ent(φz + b) ≤ ent(z) + ent(b); z = x, b = 0: ent(x) ≤ ent(x + x); φ = 0: ent(x) ≤ ent(x + z) | true; gives 0 ≤ δ ≤ ent as the Summary says | none |
| 1.2(g) | p = prod(z, b); φ = id, p = (A, B), x = C | reduces to (e); e(C) + e(A + B) ≤ e(A + C) + e(B − C), the manuscript's inequality (OAI26RHE lines 11059–11061); σ(X + U, φU + V) = (X + U, V − φX) | true | none |
| 1.2(f) | z = x, w = flip x in (e); three copies | ent(x + flip x) ≤ 2ent(x + x) − ent(x) = ent + 2δ; (X₁ + X₃, X₂ − X₃): (ent + δ) + (ent + 2δ) − 2ent = 3δ; (φ ⊕ ψ) ∘ Δ = φ − ψ | true | none |
| 1.2 Checks | point a; ℤ/2 | δ = 0; excess ent(point(2a, 0)) − ent(point(a, a)) = 0; diagonal sum is point(0) | true | none |
| 2.3(f)(i) | c = 1, −1, 0 in the point action | id + 0, 0 + id, 0 + 0 ≠ id | true for c ≠ 0 | none |
| 2.3(f)(ii) | U, V tandem at c ≠ 0 | e_V e_U′ x = e_(V∩V′) e_U′ x = 0, so e_V x = e_U x | true | none |
| 2.3(f)(iv) | l = (i, r, s), t ≠ 0 | site tilt_(−l)(t) = (t, ray(i, s)) = site(−tilt_l(−t)); negatives (−t, ray(i, r)) both; −tilt_l(t) has (−t, ray(i, s)) ≠ | true | none |
| 2.3 point action, rate | x ≠ 0 | under ceiling (n, c) iff c ≥ 0; Ge(r) iff r ≤ 0, Le(r) iff r ≥ 0; rate 0 only | true | none |
| 2.3 Mark decreasing | a ≤ b, r > 0 | cap(n, −b) ⊆ cap(n, −a); a·r ≤ b·r | true | none |
| 2.4(c) | c = 0; n = 3, a = 2, b = 0.9 and 1; n = 0 | 2/e = 0.7358 ≤ 1; e^1.1 = 3.0042 ≥ 3 > e; 3e^(−2) = 0.4060 ≤ e^(−0.9) = 0.4066; empty family Win(0, ⊤) | true | none |
| 2.4(c) bind | U = sees(t) | Π(sees t) holds, the second win lands in sees(t′) ⊆ sees(t) | true | none |
| 2.5(a), (b) | t = ∅, {c}, {1, 2}; point action | identity; two pieces with sum id; id, 0, 0, 0 | true | none |
| 2.5(c) high(l, t) + high(−l, −t) | both signs of the offset; equal signs | cut_n(ε) + cut_(−n)(−ε) = id and cut_n(−ε) + cut_(−n)(ε) = id; equal signs give 2·id | true | none |
| 2.5(c) ceiling | sign + and sign − | cut_n(d) cut_n(e) = cut_n(e) for nonzero e ≤ d, d > 0 | true | none |
| 2.5(c) uniqueness of admissible sums | g, g′ with equal germs f_j for all j | choice lemma with F_i = row(t_i): g_i = g′_i on row(t_i) at 𝒰-most i | true | none |
| 3.6(a)(ii) | ℤ/2 for W(A_w) | (ℤ/2)^(n_K) → K ⊗ ℤ/2 = 0 not injective; W(A) ⊆ (ℤ → A), A a ℂ_p-algebra, torsion-free | true | none |
| 3.6(a)(iii) | constants; δ_a δ_b | signal(const c) = Σ c_i ⊗ b_i = 1 ⊗ c, so tune(c) = c·1; δ_a δ_b = δ_a or 0 | true | none |
| 3.6(a)(iv) | d > 0 | {q₁ < −d} is a cell inside {q₁ < a}, a = −d < 0; forward kills it; cut_(−h)(d) = id − cut_h(−d) | true | none |
| 3.6(c) composition | frozen clause | first step at the station (w, f ∘ sym) of y, same radio and hue, then the second | true | none |
| 3.7(a), (b) | t = 0, ±1, −10; T ∈ (0, ¼), T ≥ ¼; g = 1 | 0.5, 0.8536, 0.1464, 0.002481; fee(−T) ≤ ½ ≤ 1/T and ≤ 1/(4T²) ≤ 1/T; #Pad(e) = 5; e^(−32g)(g + 2) ≤ e^(−g) | true | none |
| 3.7(d) | N = ∅; N ≠ ∅ | Step(x, x, id, 0), base ∘ r = id; 0.9·#N·c < #N·c (library Console.lanes has the same two cases) | true | none |
| 4.8 Digits over ℚ | H = 1, 2; w = 0; w = (k − 1)log 2, k = 34, 35 | κ₀ = 1.2279, D = 3.1490; κ₀ = 1.8382, D = 5.5975; at w = 0 the sum is e^(Hκ₀)(2 + √2); the factor 2(√2 − 2^(−k/2))/(√2 − 1) is 6.82839 at k = 34 and 6.828401 at k = 35 | true | none |
| 4.8 small Checks | 3/4, 1/3; Supplies at w = 1; tint, L = 4 | focus only, neither; b not inside b; (1, 1, 1, 1), (1, 1, ϖ, ϖ) | true | none |
| 4.9 Checks | F = ℚ | a ring map K → ℚ forces K = ℚ, not totally complex: Engines vacuous | true | none |
| Addition (i) | ℤ/2, X = Z, W = 0; uniform independent on G; noncommutative order | 2 log 2 against log 2; 2 log#G both sides; W φ(Z) φ(XZ)⁻¹ = W φ(X)⁻¹ | true, independence needed | none |
| Addition (ii) | ℤ/2, B = Y | 2 log 2 against log 2; claim ⟺ H(X ∣ V) ≤ H(X ∣ S), S a function of (B, V), B independent of (X, V) | true | none |
| Addition, triangle form | (Y, Z⁻¹, X) for (X, Z, W), φ = id | H(Y) + H(X Z⁻¹) ≤ H(Y Z⁻¹) + H(X Y⁻¹) | true | none |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.7 | yes, open head | yes: flows, desks with nonempty finite symbol sets, contexts, Q, ent_c | |
| 1.2 | PressureLawsAndTaggedPackets §§1.6, 1.7 and 1.8 | yes, open head | yes: tests and ≤; the reveal law, the product law, ent ≤ rangeLog | |
| 1.2 | PressureLawsAndTaggedPacketsPartIV 1.1 | yes, in its design on the board only | yes: bounded, shifted, additive tests; (a)–(f), the growth bound in (d), the triangular law with equality in (e) | written without the sign; settled in the last repair as not actionable, and its reason holds: that roadmap has no pull request |
| 2.3 | PressureLawsAndTaggedPackets §§1.1 and 1.3 | yes, open head | yes: cells with the rule c ≠ 0 when 0 ∈ U; the six laws | |
| 2.3 | ArithmeticTensorProductFormulaPartX §4.3 | yes, open head | yes: the datum on a set J with both clauses | |
| 3.6 | PressureLawsAndTaggedPackets §§1.4, 1.5, 1.7, 1.9 and 2.2 | yes, open head | yes: e^W for cells with the laws over A_inf, signal a ring map; forward, Carries; Dom; desks, liquid; Sound contains forwardness | |
| 3.7 | PressureLawsAndTaggedPackets §§1.5, 1.9, 2.3 and 2.4 | yes, open head | yes: flankFee(n) = (1 + n₁/‖n‖)/2 and the flank clause | |
| 4.8 | PressureLawsAndTaggedPackets §§1.4, 1.5, 2.9 and 2.10 | yes, open head | yes: Scale, Fit, Cube; designs with M, I, bands, w, prec, centres, goals, pad, v; Good with eight parameters | |
| 4.8 | PressureLawsAndTaggedPacketsPartIII 4.10 | yes, in its design on the board only | yes: layer structures with strictness; Local with r ≥ 1 | unsigned, as above |
| 4.9 | PressureLawsAndTaggedPackets §§2.1, 2.5 and 2.10 | yes, open head | yes: the tag rule at the end of §2.1; Laws as the conjunction; Engines over Galois totally complex K | |
| 4.9 | PressureLawsAndTaggedPacketsPartIII 3.7 and PressureLawsAndTaggedPacketsPartIII 4.10 | yes, in its design on the board only | yes: PrismAPI with the clauses fine and local fractions; Local | unsigned, as above |
| addition 1.4 | EntropyAndSourceCoding 1.1 | yes, main | yes: relabelling, conditioning on more, conditional entropy as an average | |
| addition 1.4 | ProbabilisticAndMetricNumberTheory §5.1a and §5.2 | yes, main | yes: the chain rule; nonnegativity of mutual information | cited as the supplier's own sections cite them |

Dependency check:

    depcheck: 104 roadmaps, 462 edges, 0 problem(s)

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); ArithmeticTensorProductFormulaPartX (#8408 at 23f50cc)
    sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Verified sound

- README read whole (491 lines): 9 sections with their clauses, 29 Checks, all recomputed (table above); none false, none vacuous.
- `Suggested.lean` read whole: 0 declarations, an empty namespace, no `set_option`. The three headlines of the Summary (the Ruzsa inequality for decks; the germ stage; the gate step from its premises) are each named in the module docstring with what the pins lack. Confirmed at the pins: neither Mathlib nor Tau Ceti has scenes, flows, decks or stages (the pinned Tau Ceti's `Flow` is a network flow, its `Stage` structures are unrelated). No padding, no stand-in.
- The supplier addition (`additions.json`, the unit and its two Lean statements): placed after `### 1.3 Fano's inequality` in the form of that heading, id 1.4 free on main, no record line, no gap, needs line in the supplier's form; both statements and the triangle form derived as its route says; its three Checks recomputed; `labelEntropy` is the definition of the supplier's own Lean file; no statement of it in Mathlib (set forms only, `Mathlib/Combinatorics/Additive/PluenneckeRuzsa.lean`), in the pinned Tau Ceti (`TauCeti/InformationTheory/LabelEntropy.lean` and its folder have no product of labels in a group) or in another roadmap (the search finds an entropy beside Ruzsa only in PressureLawsAndTaggedPacketsPartXI and PressureLawsAndTaggedPacketsPartXII, for the flow cost).
- Locators verified: 24 printed numbers of OAI26RHE with their pages (3.4.26.1, p. 214; Definition 3.92, p. 215; the inequality, p. 216; 3.6.1, p. 242; 3.6.3 and Definitions 3.113–3.114, p. 244; Definition 3.115 and the ultrapower, p. 245; 3.6.4, Definition 3.117, Lemma 3.118 and the reference [ERH], p. 246; 3.6.5 and Lemma 3.121, p. 250; Lemma 3.122, p. 251; Definitions 3.123 and 3.124, pp. 252 and 253; 3.6.6 and 3.6.7, p. 255; 3.6.8, p. 257; Lemma 3.130, p. 264; 3.6.14, 3.6.15, 3.6.16, pp. 278, 280, 282); Tao10 Theorem 1.10, inequality (16), p. 5, and its entropy form for independent X, Y, Z in Section 2, p. 8. Library declarations opened at commit 25d68c0: Flow/Rank.lean (every name of the locator line of 1.2 is declared there, and the statements of the laws of 1.2(b)–(f), among them ruzsa_map, ruzsa, ent_change, dpi, dpi′, Full.ent_dpi, fusion_excess and FullAt.rank_fusion, are those of 1.2), Flow/DPI.lean and Flow/Deck.lean (names), Sharp/Gate/Planes.lean, Sharp/Gate/Stage.lean, Sharp/Test/Station.lean, Sharp/Test/Tuner.lean, Sharp/Realize/Fee.lean and Sharp/Realize/Pad.lean (names), Sharp/Gate/Game.lean (Watch, Game, Win, Get, Integer, Live and the rules, statements read), Sharp/Gate/Microscope.lean (every name; Index, ultra, all, offset and angular read), Sharp/Test/Console.lean (Safe, watch, Console, Games, Console.lanes), Sharp/Realize/Console.lean (supply, under Angular and Grading), Sharp/Test/Transmission.lean (ConsoleSupply with Laws, transmission), Sharp/Zoom.lean (whole), Sharp/Layout.lean (whole), Sharp/Flowering.lean (GateStep), Sharp/Gates.lean (gates). Each agrees with the README's clause.
- Mathlib names at the pin, 16 checked: `Filter.Germ.const_inj` (asks `NeBot`), `Filter.Germ.LiftPred`, `Ultrafilter.of`, `Ultrafilter.of_le`, `Ultrafilter.eventually_or`, `IsIntegralClosure.isLocalization`, `isLocalizedModule_iff_isBaseChange`, `IsLocalizedModule.eq_zero_iff`, `NumberField.IsTotallyComplex`, `NumberField.RingOfIntegers.basis`, `AddMonoidHom.coprod` and the rest of the list; `Mathlib/Order/Filter/Germ/Basic.lean` has no algebra instance, as the contracts say.
- Sibling citations checked: 13 rows above; besides them, PressureLawsAndTaggedPacketsPartXI §3.8(a) (states the Ruzsa inequality for combine, as Scope and ownership says), PressureLawsAndTaggedPacketsPartIX (cites 2.3, 2.3(e), 2.4, 2.4(a), 2.4(c), 4.8, 4.8(b), 4.8(c), as the consumer line says), the design of PressureLawsAndTaggedPacketsPartVI (cites 2.3(a)–(f), 2.4(a)–(c), 4.8, 4.8(b)), AlmostPeriodicityAndBohrSets §3.1 and SaturationAndQuantifierElimination §0.4 on main.
- Merge order: no UPWARD or CYCLE line; the roadmaps named in the outline of 4.9 and under Scope (Parts VI–X) are named as later parts, on no `*Needs:*` line.
- The change of the pull request touches only this package's folder (README, `Suggested.lean`, `metadata.toml`, `sources.toml`, the addition and two reports).
- Filed text: 9 sections and the 5 paragraphs before them compared (board issue 40909); departures: R01.

Source independence: 11 passages compared with 3 sources, none shared (longest common run 6 words, a standard phrase); largest share OAI26lib, about 70 of about 105 locators; contents compared with the folder tree of OAI26lib and the table of contents of OAI26RHE: independent (Layers 1–4 against 3.4.26.1; 3.6.3; 3.6.6–3.6.8; 3.6.4, 3.6.5 and 3.6.14–3.6.16 is not a run in order, and the order is forced by the needs of 3.6 on 2.3–2.5, of 3.7 on 3.6 and of 4.9 on 3.7 and 4.8).

Research link: Layers 2–4 state the gate step of the packet calculus of OpenAI (2026), sections 3.6.3–3.6.8, and of its Lean library, which the collection's proofs on zeros of elliptic L-functions use; 1.2(e) is the flow counterpart of Ruzsa's triangle inequality for Shannon entropy (Tao 2010, Theorem 1.10). Rests on the README and on both texts as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the three headlines are carried by the OpenAI collection (github.com/openai/math, unrefereed), which meets the tests of published mathematics, personal mathematics (the source's author is OpenAI; no name matches the pull request's author) and importance. Field: mathematics. Tao10, compared only: Combin. Probab. Comput. 19 (2010), read in arXiv v5.

## Not verifiable

- The claims of 1.2(b)–(d) and (f) that pass through PressureLawsAndTaggedPacketsPartIV 1.1, and Local and the prism statement of PressureLawsAndTaggedPacketsPartIII, were checked only against those roadmaps' designs on the board, which can still change; neither has a pull request.
- The sentences on import closures in the comparison with the manuscript: not recomputed; the earlier repair reports files of the closure that are not available as text.
- For Flow/Deck.lean, Sharp/Gate/{Planes, Stage}.lean and Sharp/Test/{Station, Tuner}.lean only the presence of the cited names was checked, and Sharp/Gate/{Rates, Boxes, Track}.lean, Sharp/Test/{Radio, Widen, Frozen}.lean and Sharp/Realize/{Barrier, Debit, Moves, Cabins}.lean were not opened; the statements of 1.1, 2.3, 3.6 and 3.7(a)–(c) were checked as mathematics instead.
- Whether the seven claims of R01 are true as filed: not examined; they are absent from the text under review.

## Questions for the author

- 3.6 and 3.7 give the status T2 with the remark "the routes written here being complete for the claims stated". By the Conventions a complete route is T1. Is T2 kept only because the filed status was T2?

## Source issues

- none

## For the human reviewers

- Filed claims: seven claims of the filed §§6–7 and the route of console supply were moved at the triage to PressureLawsAndTaggedPacketsPartX, which has no design (R01); whether the move stands is a maintainers' decision.
- Sequencing: PressureLawsAndTaggedPacketsPartIII and PressureLawsAndTaggedPacketsPartIV exist only as designs on the board; this README's needs lines cite them without the section sign until they have pull requests (README lines 116, 350, 383).
- Licence: the README restates, clause by clause and under the library's names (Deck, Stage, Watch, Game, Layout and the like), definitions of the Lean library of github.com/openai/math, Apache-2.0, unrefereed; `Suggested.lean` declares nothing.
- Two additions take the id 1.4 in EntropyAndSourceCoding (C02); the order of the merges decides which is renumbered.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "af66cb5730be0ad509e428476f0951c8dcabc5d8", "job": "RT-PressureLawsAndTaggedPacketsPartV~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
