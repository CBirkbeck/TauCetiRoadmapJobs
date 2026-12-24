<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44437#issuecomment-8021774325 -->
Review (claude) of e5bae63

Verdict: accepted

**Source independence:** 10 passages compared with 2 sources (5 docstrings and definitions of OAI26lib, 5 passages of OAI26TSF), none shared beyond 5 consecutive words; largest share OAI26lib, 14 of 15 sections' locators; contents compared with OAI26lib (its folders ACT, Hop, Relay, Leak under EllipticRank/Apex): the sections group several files each and split two files (Ping, Crowd) between 2.6 and 2.9, and the order 1.2 → 1.3 → 1.4, 2.6–2.8 → 2.9, 3.10–3.13 → 3.14 is forced by the Dependencies lines: independent.

**Research link:** the activation inequality is one field of the data from which the formal assemblies of OpenAI (2026) derive the central-line statement for L-functions of elliptic curves over ℚ, rank equal to analytic rank, and finiteness of Ш; README Summary, and OAI26TSF Definitions 8.41–8.42, Proposition 8.43, Assumption 8.62.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headline 3.14(c), (d) and the notions Call, crowd, light are carried by openai/math (Leak/Spirit.lean, Relay/Call.lean, Relay/Crowd.lean, read at commit 25d68c0), which meets the published-mathematics, personal-mathematics and importance tests; the field is mathematics; no refereed source exists (OAI26TSF is an unrefereed preprint); the forms without the world rules rest on PressureLawsAndTaggedPacketsPartIII §4.9(d).

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: I found no false statement, no missing hypothesis and no departure from the filed text that changes a statement or a status. Every route of Layers 1 and 3 that is marked T1 was recomputed, the statements were compared with the collection's library at 22 of its 30 cited files, and every supplier section that exists as roadmap text was opened at its head. There are five small corrections and two format notes, none blocking; the weightiest is that the three family suppliers (Parts I, II and IV) have no roadmap text yet, so their sections could be checked only against their filed texts and are absent from the `*Needs:*` lines and from the merge order.

Source independence: 10 passages compared with 2 sources (5 docstrings and definitions of OAI26lib, 5 passages of OAI26TSF), none shared beyond 5 consecutive words; largest share OAI26lib, 14 of 15 sections' locators; contents compared with OAI26lib (its folders ACT, Hop, Relay, Leak under EllipticRank/Apex): the sections group several files each and split two files (Ping, Crowd) between 2.6 and 2.9, and the order 1.2 → 1.3 → 1.4, 2.6–2.8 → 2.9, 3.10–3.13 → 3.14 is forced by the Dependencies lines: independent.

Research link: the activation inequality is one field of the data from which the formal assemblies of OpenAI (2026) derive the central-line statement for L-functions of elliptic curves over ℚ, rank equal to analytic rank, and finiteness of Ш; README Summary, and OAI26TSF Definitions 8.41–8.42, Proposition 8.43, Assumption 8.62.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headline 3.14(c), (d) and the notions Call, crowd, light are carried by openai/math (Leak/Spirit.lean, Relay/Call.lean, Relay/Crowd.lean, read at commit 25d68c0), which meets the published-mathematics, personal-mathematics and importance tests; the field is mathematics; no refereed source exists (OAI26TSF is an unrefereed preprint); the forms without the world rules rest on PressureLawsAndTaggedPacketsPartIII §4.9(d).

## C01 — The sections of Parts I, II and IV that every target uses stand in prose and in the Dependencies paragraphs only, so the `*Needs:*` lines and the merge order do not see three of this roadmap's suppliers

ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII and ActivationOfProjectedProductsPartIV are board packages at the target stage (a filed text and a triage each); none is on main, in the merge order or in an open roadmap pull request. The design therefore keeps them off the `*Needs:*` lines (for example 1.4 reads "*Needs:* §§1.2 and 1.3" although its statement is about Light of Part IV §3.9 and matrix certificates of Part II §4.14) and names them in the sentence after each line and in the Dependencies paragraphs. The consequence shows in the dependency check, which places the roadmap right after ArithmeticTensorProductFormulaPartX: nothing holds it behind the three Parts it cannot be stated without.

I checked what can be checked. The layer prefixes agree with the layers of the three filed texts (Part I: §§1–2, 3–5, 6–8, 9–11, 12–13 in Layers 1–5; Part II: §§1–5, 6–9, 10–13, 14–16 in Layers 1–4; Part IV: §§1–3, 4–8, 9–13, 14–17 in Layers 1–4), and the definitions this design uses agree with those filed texts where I compared them (the rows marked "family" in the table below). The ids remain expectations. The package stage should move each family citation onto the `*Needs:*` line of its section as soon as the cited roadmap has text that resolves, and should not be ported before Parts I, II and IV are placed earlier in the merge order.

## C02 — The Λ-mass of a sector between two levels is planned as clause (f) of 1.5, not as a section of its own

The plan's one entry for a statement that belongs to another roadmap (the mass `mass(K)·(1/α − 1/α′)` of the part of cone(K) between two levels) is right in substance: it is general (any sector, any 0 < α < α′), it follows from PressureLawsAndTaggedPacketsPartIV §5.10(b), (c) as that section reads at its head, no roadmap I searched states it (the six PressureLawsAndTaggedPackets parts I opened state the slab mass `1/a − 1/b` and the polar form, not their product with mass(K)), and the README says twice where it belongs. But it is lettered inside 1.5, whose single `*Needs:*` line and status it shares, so another roadmap cannot cite or schedule it apart from collars and scalar certificates. The package would give it a section of its own at the end of Layer 1 (keeping 1.5(b) pointing at it), with the sentence on where it belongs.

## C03 — The Conventions promise a Lean file that states two results which are not headline theorems

The paragraph "Formal statements" says the Lean file will state the digits of 3.10 and the separation by grid labels of 1.3(a). Neither is a headline of the Summary; 1.3(a) is an inequality about reals and `Fin` with no object of the roadmap in it, and 3.10(a) is `finFunctionFinEquiv_apply` cast to `ZMod`. The three headlines (light from certificates, calls from a bank, the activation inequality) are not statable at the pins, because problems, studios, traces, prisms, arenas and cabins are carriers of other roadmaps. The paragraph would say that, name the missing carriers, and leave the file without statements; 3.10 and 1.3(a) stay README targets.

## C04 — The library's lower bound in the Check "A collar computed" of 1.5 is 0.064137, not 0.064138

With mass 1/√2, ℓ = 1 and h = 1/10: 0.0707107/1.1025 = 0.0641367. The other two values of the Check (0.070888 and 0.042426) are right.

## C05 — The sizes quoted from the manuscript's Theorem 14.1 are in its proof, on pp. 389–390, not on p. 387

Item 7 of 3.15 describes the subdivision into about (1 + t)S⁴ and S⁴ parts and the about S⁷ gradient values and locates them at "§14.2 and Theorem 14.1 (p. 387)". Page 387 holds the heading of §14.2 and the start of the statement; the subdivision is at OAI26TSF line 19418 (printed p. 389) and the gradient count at line 19440 (printed p. 390). Add "proof, pp. 389–390" to the locator in 3.15 and in the reference list.

## N01 — 3.10 lists BooleanCircuitsAndBitArithmetic §4.1 on its `*Needs:*` line although its route uses Mathlib only

The citation is as filed, and the section exists and states the word equivalence; but the route of (a)–(d) uses `finFunctionFinEquiv_apply` and two `ZMod` lemmas, so an implementer of 3.10 waits on that roadmap for nothing. It could stand in the "Known" paragraph alone.

## N02 — The list "Words with other meanings" could add the Digits of PressureLawsAndTaggedPacketsPartV

That roadmap's §4.8(b) defines *Digits* of a mode of a number field (bits with coefficients and costs), a different object from the digits of 3.10.

## Questions for the author

- Check "No wires, no ports" of 2.8 says In = Out = 0. A fleet may contain a chunk (0, m, n) with entries and no slots; Out is then a sum of records, at core(beat), of the zero bit. Is such a record the zero configuration, or does goodness of the stencil exclude such chunks? I could not decide this from the filed text of Part IV.
- 1.5(a) asks only h ≤ 1. For h ≤ 0 the cuff has empty interior, so the statement needs the empty set to be a momentum cell. The library's `spot_good` has the same hypotheses, so I take it that it is; would a Check say so?

## Adversarial table

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| 1.1(b), (c) repetition | #W = 0; M < 1 with W empty; #R = 2, #W = 1 | claim #R·0·c = 0, certificate with no indices; load #W·Σ ≤ M·Σ uses masses ≥ 0; column count P²⁰⁰·#W·#Lane ≤ P²⁰⁰·#Lane·M; library Cloning.lean: edge x.1 = z.1 ∧ y.1 = z.1 ∧ x.2.1 = z.2.1 ∧ A.edge | holds; agrees with the library |
| 1.2 good grid | q = 10⁻⁶, P = 10⁶, t = 1; Lane empty | V = 10⁶, U = 2·10⁶, H = 2·10¹²; (H+U)U = 4·10¹⁸ + 4·10¹² > 4·10¹⁸ = (1+t)HV; (1−3q)(H+U)U = 4·10¹⁸ − 8·10¹² − 1.2·10⁷; (1−q)(1−36q) = 1 − 37q + 36q² ≥ 1 − 50q; l ≥ (1−100q)x₀ − 1 ≥ (1−200q)x₀ iff 100q·x₀ ≥ 1; q²(1−200q) ≥ q³ iff 1 − 200q ≥ q | every step of (i)–(vi) holds; `Grid.Good` in Grid.lean has the same ten clauses |
| 1.3(a) grid labels | (H,U,V) = (1,2,3), λ = (0,5); U = 3, p = 0.05 | kx = 1, kz = 2, left (0,2), right (1,1); knots 1/4, 1/3, gap 1/12 ≤ 5/12; scores 0, −0.0778, −0.1444 with intercepts; 0, 0.0333, −0.0333 without | holds; the intercept is needed |
| 1.3(c), (d), (f) | half-widths | PZ: (1+t)·r·w/(2U) < w/(2V) from (1+t)V ≤ U; PY: w/(2U) + w/(2V) + t·r·w/(2U) ≤ 3w/(2P); Σ fuel = (HV)^n_ax·l·(1−q)·r^n·#Lane·dens·Πw; (1−1000q)(1−200q)(1−q)² ≥ 1 − 1202q ≥ 1 − 10⁴q | holds |
| 1.3(e), 1.4 against Part IV §9 (family) | tint (q, h, δ, 0) | PX: \|p_∗ − 1\| ≤ h/2; PY: \|p_∗ − δ\| ≤ qδ, \|χ − 1\| ≤ h/8 ≤ h/2; PZ: \|p_∗ − (1+δ)\| ≤ h/2, \|p_∗ − 1\| ≤ δ + h/2 ≤ 2q; Wet: rate_X = load·rate_Y, l(1+load)·rate_Y ≤ m·rate_Y | the clauses of a good facet and of a valid prism in the filed text of Part IV are all met; no blocks gives c ≤ 0 |
| 1.5(b), (f) collar mass | ι empty; K = [−1,1], ℓ = 1, h = 1/10 | 1/α − 1/α′ = (h/ℓ)/(1 − h²/4); c₁ = 1/2, mass 1/√2; exact 0.070888, library bound 0.064137, required 0.042426; (1−4q)(1+q/2)² = 1 − 3q − 15q²/4 − q³ < 1; "offers" is strict (max(e₀, 0) < Λ) and holds since Λ > 0 | holds; one digit wrong in the Check (C04) |
| 1.5(d) scalar prism (family) | w = (1−δ)/δ | \|χ − w\| = \|p_∗ − (1−δ)\|/δ ≤ wh/2; Σ rx = (1−4q)h·Σ mass ≤ q·ry; (1−1000q)(1−4q) ≥ 1 − 10⁴q; diagonal clause gives one facet and one lane | holds |
| 2.6 | no wires; ρ ≥ 0 | cap = 0, activation 0, Light only for c ≤ 0; library `high_bound` carries 0 ≤ ρ, as (d) does | holds |
| 2.7 meshing | K = [−1,1], L₁ = [0,2], L₂ = [−3,−1/2]; no L_z | pieces [−1,−1/2], [−1/2,0], [0,1]; (−1/2, 0) misses both cones; with no L_z the set {K} | holds; library `mesh_sector` has the same three conclusions |
| 2.8 | face −p_∗, d > 0; Radar of Part IV §16 (family) | dab = (log 2/d)·(−p_∗), value −log 2/d on dir(x); the radar allows e_i = 0, so the guard can have a record at core(0) | holds; the direction near → far agrees with In at depth(i), Out at beat |
| 2.9(a), (c), (d) | one edge; D = Z = 1 | joined pairs = {(x, y) : edge(x, y, z)} by validity of the grouping; toll/Z ≤ ρ·act − (credit − toll)/Z ⇔ credit/Z ≤ ρ·act; beat = 0.0866434 | holds; library `call [WAPI] (bank : Bank R) : Call E` |
| 2.9(e), 3.14(e) | supplier | PressureLawsAndTaggedPacketsPartIII §4.9(d) at its head reads "WAPI holds", status T1 from its (c) and 3.8 | supported as cited |
| 3.10 | 6, 5 ∈ ℤ/8; 7 ∈ ℤ/9; k = 0 | (0,1,1); 2·5 = 2 = 2 + 0, 4·5 = 4 = 0 + 4; 7 = 1 + 2·3, 6 + 6 = 3 = lift(1); ℤ/1 makes lift non-injective | holds for k ≥ 1 as stated |
| 3.11(c) | q_∗ = a; a = 1/2 | d·p_∗ + (d + 1/a)·q_∗ = d + q_∗/a ≥ d + 1 ≥ d + ρ; f_x f_y − g_x g_y = f_x(f−g)_y + (f−g)_x g_y in any commutative ring | holds |
| 3.12(f) | a = 1/2, d = 0, ρ = 1 | (d+D′)H + (d+D′)cap + ρ·act ≤ β + d·cap + 2D′·cap gives ρ·act ≤ β + D′·cap − (d+D′)H | holds; library `exchange` has the same hypotheses (0 < a, range [a, 1−a], 0 ≤ ρ ≤ 1, 0 ≤ d, disjoint roots) |
| 3.13(b) | k = 3; b = 1/2 and 3/4 | times 6, 4, 2; (time+2)(1−b) = (1−b)time + 2(1−b) ≥ (1−b)time + 1 iff b ≤ 1/2; 1 + (1−b)time + 2k − (1−a)time = 2k + 1 − (b−a)time | holds; library `release` has depths 2k and 2k + (1 − (b−a)·2k) |
| 3.14(a)–(c) | ι empty, k = 3; (b−a)·2k = 1 | cap = 4·log 2·D/Z = xCap + yCap; ρ·act ≤ H(out) + 2k·cap + cap/a − (2k + 1/a)·H(wire bits); Ready of Part II §15(b): 0 < a ≤ b ≤ 1/2, (b−a)·2k ≤ 1, k > 0 | holds; library `play`, `Call.spirit`, `Ready`, `Spirit` read line by line |
| 3.14(f) | F = ℚ(2^(1/3)) | three embeddings into ℂ_2; `IsAlgClosed.lift` for R = ℚ, S = F, M = ℂ_[2] | holds |
| 3.15 | locators | Definitions 8.41, 8.42, Proposition 8.43 on p. 203; Theorem 8.45 p. 204; digit depths (k − i)/(1 − b) p. 206; Definition 8.61, Assumption 8.62 p. 222; §9.5 from p. 262, the check at the prime two p. 264; §14.2 and Theorem 14.1 p. 387 | agree; one locator incomplete (C05) |

## Verified sound

- Library declarations opened at the pins: `finFunctionFinEquiv`, `finFunctionFinEquiv_apply` (Mathlib/Algebra/BigOperators/Fin.lean), `finProdFinEquiv` (Mathlib/Logic/Equiv/Fin/Basic.lean, (a, b) ↦ b + n·a), `Nat.ceil_lt_add_one`, `Nat.lt_floor_add_one` (Mathlib/Algebra/Order/Floor/Semiring.lean), `one_add_mul_le_pow` (Mathlib/Algebra/Order/Ring/Pow.lean, −2 ≤ a), `Function.Embedding.nonempty_of_card_le` (Mathlib/Data/Fintype/EquivFin.lean), `IsCompact.eventually_forall_of_forall_eventually` (Mathlib/Topology/Compactness/Compact.lean), `PadicComplex.isAlgClosed`, `PadicComplex.charZero` (Mathlib/NumberTheory/Padics/Complex.lean), `IsAlgClosed.lift` (Mathlib/FieldTheory/IsAlgClosed/Basic.lean), `ZMod.natCast_eq_zero_iff`, `ZMod.val_lt` (Mathlib/Data/ZMod/Basic.lean), `TauCeti.zmodAddMulEquiv`, `TauCeti.zmodAddMulEquiv_symm_apply` (TauCeti/Data/ZMod/AddMulEquiv.lean). All 15 exist with the stated content.
- Supplier sections opened at the heads of their pull requests, each existing and stating what is used: PressureLawsAndTaggedPackets §§1.1, 1.2 (band (1, 2) has mass 1/2), 2.1; PressureLawsAndTaggedPacketsPartII §§1.2, 1.3, 1.13; PressureLawsAndTaggedPacketsPartIII §§1.2(b), 4.9(d); PressureLawsAndTaggedPacketsPartIV §§2.2, 5.10(a), (b), (c), (f), 5.11; ArithmeticTensorProductFormulaPartX §2.5; BooleanCircuitsAndBitArithmetic §4.1. On main: ConvexAnalysisAndDuality Layer 1 (1.1–1.4), ScatteringDiagrams §1.1, TuttePolynomialAndArrangements §3.1.
- OAI26lib, 22 files read at commit 25d68c0 (Cloning, Grid, Choice, Ink, ACT/Light, Cuff, Hop/Light, Crowd, Call, Apart, Guard, Station, Bid, Return, Roll, Cross, Tray, Exchange, Stagger, Leak/Spirit, Spirit, Hospitality): every declaration the README names in the files I opened is there with the statement the README gives.
- Dependency check: `candidate: ActivationOfProjectedProductsPartV is not in the merge order yet; checked as if placed after ArithmeticTensorProductFormulaPartX`, `depcheck: 109 roadmaps, 501 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s)` (CYCLE, UNRESOLVED, HELD, NO-NEEDS, UNSECTIONED), with the six suppliers above read at their heads.
- The plan's entry for the collar mass: its supplier is this roadmap, PressureLawsAndTaggedPacketsPartIV being a pull request; the README states it and says where it belongs (C02 on its form).
- Overlap check: read PressureLawsAndTaggedPacketsPartIV, PressureLawsAndTaggedPacketsPartII, PressureLawsAndTaggedPacketsPartV, PressureLawsAndTaggedPacketsPartIII, PressureLawsAndTaggedPacketsPartXII, ArithmeticTensorPrices; shared objects: sectors, the angular measure and fresh sector stations (owner PressureLawsAndTaggedPacketsPartIV, cited here), WAPI and arenas (owners PressureLawsAndTaggedPackets and PressureLawsAndTaggedPacketsPartIII, cited here); nothing owned twice.
- Downstream use: 3.14(d), (e) (the filed headline; consumer SimultaneousArithmeticRealization), 6 clauses: studio E → Part II §2.6(a); embedding of its field into ℂ_2 → Mathlib `PadicComplex`; arena of its costs at v → PressureLawsAndTaggedPacketsPartIII §1.2(b); bank → Part IV §1.1(d); WAPI → PressureLawsAndTaggedPackets §2.1, discharged by PressureLawsAndTaggedPacketsPartIII §4.9(d); "satisfies the activation inequality" → Part II §4.15(c). The three family providers are filed texts, not yet roadmap text (C01).
- Downstream use: 3.14(f), 4 clauses: scene with modular prices → PressureLawsAndTaggedPacketsPartII §1.13(e); number field F → Mathlib; costs with bank arenas → Part IV §2.8(b); an embedding F → ℂ_2 → Mathlib `IsAlgClosed.lift`.
- In Lean: none of the three statements is statable at the pins (no carrier for studios, problems, traces, prisms, arenas); this lane does not elaborate, so no trial statement was written.
- Principles: no shortcut (3.10 in every base, any number field, no Galois hypothesis), no re-planned roadmap, no algorithm, no copied passage, no machine path, no pull-request number in the README.
- Filed text: 15 sections and the four preamble paragraphs compared; departures: none. Two things moved and are recorded here, not raised: in §7 (board issue 41539) the addition to ConvexAnalysisAndDuality stands in the "Known" paragraph and under "Compared only" rather than on the `*Needs:*` line, which matches the filed route (it does not use the addition); and the remark of the filed §8 that the guard has no record at core(0) is not carried, rightly, since it fails when some e_i = 0, which the radar allows.

## Not verifiable

- The sections of ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII and ActivationOfProjectedProductsPartIV: no roadmap text exists; compared with their filed texts on the board for Part II §§6, 14, 15, 16 and Part IV §§8, 9, 10, 13, 14, 16, 17 only. Part I was not compared.
- The typeset form of Proposition 8.43: the text extraction of the PDF does not show how far the division by N reaches (OAI26TSF lines 10122–10124); the design reads it from the LaTeX source, which I did not open.
- Eight library files named in the locators (Windows, Tints, Facet, Flood, Mix, Step, Ping, Break) were not opened.
- Elaboration: not available in this lane; a design has no Lean file.
- Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- Scope: every source is OpenAI's unrefereed preprint and Lean library (openai/math, commit 25d68c0); the roadmap is in scope by the maintainers' decision 1 alone.
- Order: Parts I, II and IV of the family are board packages without roadmap text; this design would be placed in the merge order after ArithmeticTensorProductFormulaPartX, ahead of suppliers it cannot be stated without (C01).
- Licence: the README restates an Apache-2.0 library file by file and names its declarations in the locators; no Lean file exists yet to compare.
- Clauses 2.9(e), 3.14(e), 3.14(f), 3.10(d) and 1.5(f) have no declaration in the library; the first three rest on "WAPI holds" of PressureLawsAndTaggedPacketsPartIII §4.9(d), itself a composition the library makes only inside proofs.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e5bae63b5ce44432a08ef604600e933782891ae7", "job": "REV-DESIGN-ActivationOfProjectedProductsPartV", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
