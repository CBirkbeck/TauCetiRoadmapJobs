<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43516#issuecomment-7988817104 -->
Review (claude) of fe6e8b8

Verdict: needs_changes

**Source independence:** 14 passages compared with 2 sources (the eight sections against the seven library files statement by statement, the four manuscript places, and the prose of the Conventions and of the comparison sentences in 2.5, 3.6, 3.7 and 3.8); none shared beyond formulas and one five-word noun phrase of a definition; largest share OAI26lib, about 150 of about 160 locators; contents compared with OAI26lib: a folder of modules with no table of contents; the eight sections correspond to its seven files, in the order their imports and the `*Needs:*` lines force (1.2 → 2.3 → 2.4 → 2.5 → 3.6 → 3.7 → 3.8, with 1.1 beside 1.2), and the three layers are the roadmap's own grouping: independent.

**Research link:** the triform, tiles and the reference folio are the Lean form of the ternary operation of OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers* (2026), Lemma 3.122 with Definitions 3.123 and 3.124, used in that collection's formal proof of its uniform width bound; README Summary and OAI26RHE pp. 251–253.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the test of published mathematics for the OpenAI library, whose declarations tri.sign, decompose, Compatible.close and Game.folio I opened; the manuscript is an unrefereed preprint. Field: mathematics. Personal mathematics: author OpenAI, no match with the pull request's author. Fit: rests on the family's Parts V and VI and Mathlib's Cramer's rule.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Two headline sentences of the Summary do not state what the layers prove: the determinant of a tile is bounded in absolute value only, and the closeness of shares needs weights of sum 1

   A reader who takes the Summary's headlines as the theorems of the roadmap (they are meant to be exactly those, with the same hypotheses) gets one conclusion that is not proved and one statement that is false.

   In the headline on the decomposition into tiles (line 9) each tile carries "slope labels on two axes whose determinant is at least e^(−512ρ)". Section 2.5(a) (line 214) asks `abs(Δ(L.s, R.s)) ≥ γ²`, and 2.5(b) cannot give more: in its third case the determinant is negative. The README's own Check has the instance: for γ = 1 and s = (2, 1, 0) the lemma takes j = 2 and gets Δ(shift_2 s, t) ≤ −2 on the whole half-space (line 237). So the headline promises Δ ≥ γ² where the theorem gives only abs(Δ) ≥ γ².

   In the headline on compatible shares (line 10), "two weight triples whose weighted label means lie within 4e^(−10⁹ρ) of the same two output labels differ by at most e^(−ρ) in each coordinate". Section 3.6(a) asks the triples to be interior, and the route of 3.6(b) uses that both have sum 1 (Σζ = 0, which makes the system 2 × 2). Without it the statement fails: take labels s = (1, 0, 0) and t = (0, 1, 0), so Δ = 1 ≥ e^(−512ρ), and the triples u = (0, 0, 0) and v = (0, 0, 1). Then u·s = v·s = 0 and u·t = v·t = 0, both within 4ε of the out label 0, and u and v differ by 1 in the third coordinate. "Weight triple" is not defined in the README, so nothing supplies the missing condition. The same sentence says "determinant at least" where the triangle of 2.5(a) has the absolute value.

   The smallest change: in line 9 write "whose determinant is at least e^(−512ρ) in absolute value", and in line 10 write "For two stencils on two axes whose labels have determinant at least e^(−512ρ) in absolute value, two interior triples (entries in [0, 0.95], sum 1) whose weighted label means …". With these words the instance above is excluded (u has sum 0) and the j = 2 case of 2.5(b) is covered.

**Summary.** The design needs one change before it is accepted: two headline sentences of the Summary state their hypotheses differently from the layers, one of them claiming a sign of a determinant that 2.5 does not prove and the other omitting that the weights sum to 1, without which it is false. Everything else I checked holds: the eight sections agree with the seven library files at their locators, every route and every numerical side condition was recomputed, and no filed statement is dropped or changed. There are four small corrections and two format notes, none blocking. The two suppliers, PressureLawsAndTaggedPacketsPartV and PressureLawsAndTaggedPacketsPartVI, have no design yet, so their cited sections could be compared only with what was filed for them (see Not verifiable and the note to the human reviewers).

## C01 — The Conventions and the Scope speak of Parts V, VI, VII, IX and X as texts a reader can open

The Conventions (line 31) say that PressureLawsAndTaggedPacketsPartV and PressureLawsAndTaggedPacketsPartVI "keep the filed numbers as minor ids: Part V's §§3 and 4 are its sections 2.3 and 2.4", and the Scope (lines 380–381) says that the tie and the power lemma "belong to" PressureLawsAndTaggedPacketsPartVII and that PressureLawsAndTaggedPacketsPartIX "builds" corrections on the folios. None of these parts has a README: on the board each is a filing with its triage. A reader who looks for a heading 2.3 of Part V finds none. Say that these are the planned parts of the family and that the ids are the ones planned for them; for Parts VII, IX and X, that the listed subjects are outside this roadmap and planned there.

## C02 — Three `*Needs:*` lines omit a section their text uses

Sections 3.7 and 3.8 fix "a resolution ρ" and use its constants (e^(−ρ) in the patch, Replaces and Funded(ρ, …); the count of pages), which are 2.3(a); their `*Needs:*` lines (302, 334) and the Dependencies paragraph (353) list 1.1, 2.5, 3.6 (and 3.7) but not 2.3. Section 2.3(b) defines After through Mark and points, which are PressureLawsAndTaggedPacketsPartV §2.3; its line (165) lists only §2.4 of that part. No cycle arises either way; add the three items so that the lines list what the text uses.

## C03 — "Regular" maps are defined in 1.1(a), while the specification lists them with Part VI, and the Scope names no owner

The specification (its paragraph "Owned elsewhere", board issue 40984) takes Regular maps from Part VI; what was filed for Part VI (board issue 40971, its §5) defines maps linear for a stage but has no notion called regular. The design defines the word in one line of 1.1(a) (line 54), which is a reasonable way out, but the list "This roadmap owns" (line 363) does not mention it and the supplier contract for Part VI does not either. Add it to one of the two, so that Part IX, which uses Triple(f ∘ D, f(x)), knows where to cite it.

## C04 — The Check "The cut on the product term" needs 1 ≠ 0

The Check (line 93) says that without the slice on the product term the value at (1, 1, 1) would be 1, "which has rate 0 and not r_p". In the zero algebra 1 = 0 lies in every port and has every rate, and nothing in the cited definition of a stage excludes it. Add "when 1 ≠ 0 in A".

## N01 — Words of the process in the Conventions and in 2.5(b)

"The filed text of this roadmap", "the filed number", "the filed clauses", "the filed lemma" (lines 22–32, 218) refer to a document a later reader does not have. "The family's numbering §1–§8" says the same.

## N02 — The letter k has two meanings in 3.8(b)

In the third law of Eval and its route (lines 322, 330) k is both the page index of the sum and the count of the track ("Σ_k value_k(Z_k) ∈ T(k, r_p)"). Another letter for the pages would do.

## Adversarial table

Values are mine, recomputed; γ, Θ, ε are the gap, radius and accuracy of a resolution ρ.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Summary, decomposition headline | s = (2, 1, 0), γ = 1 | 2.5(b) picks j = 2, shift_2 s = (0, 2, 1), a = b = 1, Δ = −((t_0 − t_2) + (t_1 − t_2)) ≤ −2 | "determinant at least" not proved; abs(Δ) ≥ γ² is | R01 |
| Summary, closeness headline | s = (1,0,0), t = (0,1,0), u = (0,0,0), v = (0,0,1) | Δ = 1; u·s = v·s = 0, u·t = v·t = 0; abs(u_2 − v_2) = 1 > e^(−ρ) | false without sum 1 | R01 |
| 1.1(a)–(b) triform, shift | shift_1(a, b, c) = (b, c, a) | terms s_p(bca), sel(b, ca), sel(c, ab), sel(a, bc): the four terms of tri(a, b, c) | holds | none |
| 1.1(c) grading and ink | B = Ge; hue h with P = V = h, Q = A | product in B(d_0 + (d_1 + d_2)); sel(X_i, X_jX_k) with P = B(d_i), Q = B(d_j + d_k); A and h are All, hence Hardy; h·A ⊆ h | holds | none |
| 1.1(d) signs | x = 1; x with x² = 1 | x³ = x; s_p(x) − 3·sel(x, 1) = s_p(x) − 3s_p(x) = −2s_p(x); at x = 1 both sides 0, as s_p(1) = 0 | holds; positivity is what gives sel(x, 1) = s_p(x) | none |
| 1.1(e) exclusion | rates (0.96, 0.02, 0.02)·r_p | 0.96 > 0.91 = hi: first select is the product term; 0.02 < 0.89 = lo: the other two vanish; value 0 | holds | none |
| 1.1(e) shape | rates (0.5, 0.3, 0.2)·r_p | t = (0.5, 0.3, 0.2), sum 1, max 0.5 ≤ 0.95 | holds | none |
| 1.1(f) | J = ∅; singletons | J = ∅: X_0 = 0, both sides 0; singletons: identity | holds | none |
| 1.1(g) | κ = (0.5, 0.1), c = 0.7; c ≥ 1 | hi = 0.6 < 0.7; 1 − 0.7 = 0.3 < 0.4 = lo; for c ≥ 1 the hypothesis d_0 > c·r_p with Σd = r_p, d ≥ 0 is empty | holds | none |
| 1.1 Check, product term | A = 0 | 1 = 0 has every rate | the Check's sentence fails there | C04 |
| 1.2(a) keep, flip, clip | a = 1, ε = 0.1, ε′ = 0.2; b = 1.5 | high(l, 0.8) fixes (0.8 < 0.9), high(l, 1.2) kills (1.1 < 1.2); flip: Slope(−l, −1.1) and Slope(l, 0.9); clip to 1.5: Slope(l, 1.4) from Slope(l, 1.5), Slope(−l, −1.6) from Slope(−l, −1.1) | holds | none |
| 1.2(b) mesh | (1, 1); (0.4, 1); (1, 1) with N = ⌈H/δ⌉ | N = 2, labels −2..1, λ_2 = 2 ∈ (1, 3], 4 ≤ 6; N = 4, 8 ≤ 15, λ_4 = 1.6; variant: λ_1 = 1 = H, strictness lost | holds; the + 1 is needed | none |
| 1.2(c) | ticks kδ, −N ≤ k < N | b − a = 2N ≤ e^g; t_(−N) < −H = s, −s′ = H < t_N; size 65g | matches the bins of Part VI's filed §9(d) | none |
| 1.2(d) cover | unit mesh, rate r > 0 | high(l, −2)x = x as −2r < −r; high(l, 2)x = 0 as r < 2r | holds | none |
| 2.3(a) | ρ = 32 | γ = e^(−8192), Θ = e^(3.2·10⁸), ε = e^(−3.2·10¹⁰); 6e^(16384) ≤ e^(19200); 10⁷ + 10⁹ = 1.01·10⁹, 48e^(1.01·10⁹ρ) ≤ e^(10¹⁰ρ); 7e^(8192) ≤ Θ | holds | none |
| 2.3(c) | cut word over j ≠ i | box(s_p y) = box(act u (s_p x)) = act u (box(s_p x)), and act u keeps Mark(m, ·) on axis i | holds | none |
| 2.3(d) budgets | ρ = 32 | 42 ≤ e^8 ≈ 2981; 2e^(−8192) ≤ e^(−4096); 3ρ + 1 = 97 ≤ 128; 900ρ + 2 ≤ 1000ρ; 32000ρ + 1 ≤ 10⁵ρ; e^(600ρ) ≤ e^(890ρ); 2ρ + 2 = 66 ≤ 88 = 3ρ − 8 | holds | none |
| 2.4(b) shelves | a = b = 1, λ = −1, μ = 0.5 | u = true: (1 − γ) + (−0.5 − γ) = 0.5 − 2γ ≥ −2γ; u = false: −0.5 − 2γ < −2γ | orientation rule needed, holds | none |
| 2.4(b) refinement | s = (1, 0, −1), κ = (−5, 7, 3), (a, b) = (1, 0) | clipped labels (1, 7, −1); (−1 + γ) ≤ 1 | Spec survives | none |
| 2.4(b) budgets | q ≥ 10¹⁰ρ | 600ρ ≤ 4q; 3q + 1 ≤ 4q; 2q + 1 ≤ 3q; 65·1000q = 65000q ≤ 10⁶q; 2e^(1200ρ) ≤ e^(2000ρ) ≤ e^(2q − 1); 2000 + 3·10¹⁰ ≤ 10¹¹ | holds | none |
| 2.5(a) Δ | (1,0,0), (0,1,0); swapped | 1; −1; expansion equals det of rows (1,1,1), s, t | holds | none |
| 2.5(b) | three cases; s = (2,1,0), γ = 1, j = 0; γ = −1, s = 0 | case 1: Δ = a(t_0 − t_2) + b(t_1 − t_2), a = s_2 − s_1, b = s_0 − s_2; case 2 with shift_1; case 3 negative; t = (2x, x, 0) gives Δ = 0; γ = −1 gives 0 < 1 | holds; rotation and γ > 0 needed | none |
| 2.5(c) | ε < 2ε | keep fixes x_j under both boxes; L box lands in Mark(L.l, (L.s_j − 2ε)r_p) ∩ Mark(−L.l, −(L.s_j + 2ε)r_p), kept by the R box (axes 0 ≠ 1) | holds | none |
| 2.5(d) budgets | ρ = 32 | ρ + 3 = 35 ≤ 64; 10⁶·10¹¹ρ = 10¹⁷ρ ≤ 10¹⁸ρ; 10¹¹ρ ≤ 10¹⁸ρ − ρ − 3; 10²⁴ρ ≤ 10²⁵ρ; words 2 + 2 = 4, 4 + 2 = 6 | holds | none |
| 3.6(b) | s = (1,0,0), t = (0,1,0), u = (0.5,0.3,0.2), v = (0.4,0.4,0.2) | ζ = (0.1, −0.1, 0), σ′ = 0.1, τ = −0.1, ζ_0Δ = 0.1, ζ_1Δ = −0.1; bound 96εΘ/γ² ≤ e^(−ρ)/2 since 10⁹ − 10⁷ − 513 > 0 and 192 ≤ e^((…)ρ) | holds | none |
| 3.6(c) | v·s = λ ± 5ε | above: λ + ε < v·s − 2ε, both cuts fix, box 0; below: v·s + 2ε < λ, both kill, box 0; cover: −8Θ ≤ −3Θ − 2ε | holds | none |
| 3.6(d) | — | R(L y) ≠ 0 gives L y ≠ 0; L(R y) = R(L y) gives R y ≠ 0 | holds | none |
| 3.7(b), (c) | v_j = 0; v_j > 0; k = 0 | σ_j ≤ abs(σ_j − v_j) ≤ e^(−ρ), so Z_j = Z′_j and m_j = 0, T(0, 0) = A; q = (i_j, v_j·r_p) is a point with r_q/r_p = v_j | holds | none |
| 3.8(a) | ρ = 32 | 2·10¹¹ + 2·10¹⁰ = 2.2·10¹¹ ≤ 10¹² | holds | none |
| 3.8(c), (d) | characteristic 0, 3, 2 | 3: −2 = 1; 2: the only sign is 1, e(1) = 1, s_p(1) = 0, (−2)⁻¹ = 0, identity 0 = 0, tiles sound by 2.5(d) | holds over every field | none |

## Duplication, ownership and suppliers

Nothing on main or in an open roadmap states a triform, a corner knife, slope bins, live games or a reference folio (searched by object in the READMEs). The pinned Tau Ceti has none of them. Mathlib declarations opened at the pin: `Matrix.adjugate_mul` and `Matrix.adjugate_fin_two` (`Mathlib/LinearAlgebra/Matrix/Adjugate.lean`), `Matrix.det_fin_two` (`Mathlib/LinearAlgebra/Matrix/Determinant/Basic.lean`), `Fintype.sum_prod_type` (the additive form of `Fintype.prod_prod_type`, `Mathlib/Data/Fintype/BigOperators.lean`), `Int.ceil` (`Mathlib/Algebra/Order/Floor/Defs.lean`), `Filter.atTop` and `Filter.Eventually`. DispersiveHarmonicAnalysis §2.2 exists on main (bilinear Fourier multipliers) and is named for comparison only. TateShafarevichFiniteness is on main; ZerosOfEllipticLFunctions and RankAndOrderOfVanishing are open roadmaps.

Overlap check: read PressureLawsAndTaggedPackets, ArithmeticTensorProductFormulaPartVII, ArithmeticTensorProductFormulaPartIV, ArithmeticTensorProductFormulaPartVI, NoPatchRuleByDiagonalizationPartVIII; nothing shared (the "patch" and "selector" of those roadmaps are other objects, as the Conventions say).

Supplier citations, compared with what was filed for the two parts (they have no README; see Not verifiable):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPacketsPartV §§2.3, 2.4 | filed §§3, 4 | yes: stages, ports, rates, Mark, hues; watches as K-algebra maps with positive rooted values | planned ids |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §§1.3, 1.5, 1.6, 2.7 | filed §§3, 5, 6, 7 | yes: products of Ge and Le, one rate, s_p(1) = 0 in (d); forms, Hardy ports, location of an input in (c); tracks; selector laws (b)–(d) for every knife | planned ids |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §§1.3, 1.4, 3.9 | filed §§3, 4, 9 | yes: high cuts at a rate in 3(e); slopes, boxes, matching; bins with b − a ≤ e^g and size 65g | planned ids |
| 2.3 | PressureLawsAndTaggedPacketsPartV §2.4; PartVI §§1.3, 1.4, 3.9, 3.13 | filed §4; §§3, 4, 9, 13 | yes: compact move at −e^(32g), batch rule n ≤ e^(a−b); one cut and scatter of size 32g; words over another axis commute with boxes | planned ids |
| 2.4, 2.5 | PressureLawsAndTaggedPacketsPartVI §§1.3, 1.4, 3.9, 3.13 | as above | yes: forks of meet and away in 4(a); reads chain | planned ids |
| 3.6–3.8 | PressureLawsAndTaggedPacketsPartV §§2.3, 2.4; PartVI §§1.3, 1.4, 1.6, 3.9, 3.13 | as above | yes: slope at a slice of rate r ≥ 0 for rooted elements in 4(b); Like gives slice differences in the hue | planned ids |

Dependency check:

```
candidate: PressureLawsAndTaggedPacketsPartVIII is not in the merge order yet; checked as if placed after ZerosOfEllipticLFunctions (the intake inserts it when its design is accepted)
depcheck: 91 roadmaps, 372 edges, 0 problem(s)
```

No UPWARD and no CYCLE line. The section check reports 38 lines, all of one kind, for example

```
UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartVIII/README.md:82: PressureLawsAndTaggedPacketsPartV §2.3: no roadmap has that name
```

(PressureLawsAndTaggedPacketsPartV §2.3 five times and §2.4 eight; PressureLawsAndTaggedPacketsPartVI §1.3 six, §1.4 five, §1.5 one, §1.6 three, §2.7 one, §3.9 four, §3.13 five). No CYCLE, HELD, NO-NEEDS or UNSECTIONED line. The lines are true of the tree as it is and no edit of this README clears them. The plan declares no gap, and the README has no "must provide" line. Every list of another roadmap's sections on a `*Needs:*` line or in a Dependencies paragraph carries the roadmap's full name and `§§`.

Source independence: 14 passages compared with 2 sources (the eight sections against the seven library files statement by statement, the four manuscript places, and the prose of the Conventions and of the comparison sentences in 2.5, 3.6, 3.7 and 3.8); none shared beyond formulas and one five-word noun phrase of a definition; largest share OAI26lib, about 150 of about 160 locators; contents compared with OAI26lib: a folder of modules with no table of contents; the eight sections correspond to its seven files, in the order their imports and the `*Needs:*` lines force (1.2 → 2.3 → 2.4 → 2.5 → 3.6 → 3.7 → 3.8, with 1.1 beside 1.2), and the three layers are the roadmap's own grouping: independent.

Research link: the triform, tiles and the reference folio are the Lean form of the ternary operation of OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers* (2026), Lemma 3.122 with Definitions 3.123 and 3.124, used in that collection's formal proof of its uniform width bound; README Summary and OAI26RHE pp. 251–253.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the test of published mathematics for the OpenAI library, whose declarations tri.sign, decompose, Compatible.close and Game.folio I opened; the manuscript is an unrefereed preprint. Field: mathematics. Personal mathematics: author OpenAI, no match with the pull request's author. Fit: rests on the family's Parts V and VI and Mathlib's Cramer's rule.

## Questions for the author

- Part IX is said to consume "the reference folio (3.8(a)–(c))". Should it cite 3.8(d) where it works over a general field, or is characteristic 0 all it needs?

## Verified sound

- Sampled sections, 8 of 8 (1.1, 1.2, 2.3, 2.4, 2.5, 3.6, 3.7, 3.8): each statement and hypothesis agrees with the library file at its locator. Opened: Triform.lean (Interior, Stage.corner, Stage.tri, tri.sign, tri.diff, tri.grade, tri.mark with the axis off the spindle, tri.exclude, tri.shape, Stage.Triple, Triple.map with Regular, Watch.tri_sum; OAI26lib lines 62–315); Binning.lean (Bounded, Near and its four laws, Matches.keep, Mesh with n = ⌈rad/step⌉ + 1, edges, short, near, Game.mesh, Mesh.cover); Preparation.lean (the constants −256, 10⁷, −10⁹, the meshes, room, the three sizes, After, Small, Prepared, Prepared.take, the bound 63 through an injection, prepare at 2ρ); Separation.lean (Stencil with 3·radius, Row, Spec, Fence, Sound, Total, Total.trans, shelf, orient, clip, refine_row at 3q, separate at q with 10⁶q and length 2); Triangle.lean (det, pick, Triangle on axes 0 and 1 with gap² ≤ abs(det), Tile with 10²⁵ and length 4, decompose at ρ + 1, cut of length 6, Sound.read, fits); Simplex.lean (Pair, Compatible with 4·eta, close, anchor, Near.mark, Near.label, Near.cover, post of length 2, Fits.sum, Fits.compatible); Patch.lean (Share, Children, Spare, Patch, value, Replaces, ink, Funded, track, Pages with 10¹², Folio.Sound and Eval with the inverse of −2, Sign, Game.folio with CharZero used only to invert −2).
- Manuscript locators: Lemma 3.122 on p. 251, Definition 3.123 with the paragraph after it and the start of "Three slots" on p. 252, the rest of "Three slots" and Definition 3.124 with its claim on p. 253 (OAI26RHE lines 12806, 12881, 12898, 12932, 12944); the page markers agree with the running heads there. The README's descriptions of these passages are accurate. No locator was flagged as unverified by the author.
- All 25 Checks evaluated; all true and each tells the stated object from a named wrong variant, except the wording noted in C04.
- All eight `*Needs:*` lines and the three Dependencies paragraphs read: no cycle, no forward reference, no later roadmap; omissions in C02.
- No machine path, pull-request number, LaTeX delimiter, `gap:` token or `set_option` in the README, the plan or the manifest. The plan's 32 targets agree with the README's clauses; its `gaps` list is empty. The design has no Lean file: this lane does not elaborate, and nothing was elaborated.
- Downstream use: the reference folio (3.8(c), (d); consumer PressureLawsAndTaggedPacketsPartIX), 6 clauses: field K → Mathlib; live game → PressureLawsAndTaggedPacketsPartV §2.4(b) (planned id); resolution → 2.3(a); sign → 3.8(a); Get at ρ + 1 → PressureLawsAndTaggedPacketsPartV §2.4(a), (c); folio with Sound → 3.8(a) with 2.5(a), 3.6(a), 3.7(a).
- Downstream use: decomposition into tiles (2.5(d)), 5 clauses: live game → as above; integer signal of size ρ → PressureLawsAndTaggedPacketsPartV §2.4(a); tiles and Sound → 2.5(a); Total → 2.4(a) with 1.1(f); the count → 2.4(b).
- Downstream use: the identity on signs (1.1(d)), 4 clauses: stage and point → PressureLawsAndTaggedPacketsPartV §2.3(d), (e); positive → §2.3(e); triform → 1.1(a) with PressureLawsAndTaggedPacketsPartVI §2.7; slice → §2.3(d).
- Filed text: 8 numbered sections and the 5 paragraphs before them compared (board issue 40984); departures: none. Every clause §1(a)–§8(c) is carried under the same letter with its status; §8(c) keeps "proved in the collection's Lean development" and its hypothesis of characteristic 0, with 3.8(d) added beside it; §5(b) is stated for every γ > 0 with the filed case named; the citations of Parts V and VI follow those parts to the ids planned for them. The consumer pointers to Parts VII and IX are carried by roadmap name without section numbers, those parts having no headings yet. Beyond the filed text: 1.1(g), 2.5(b) for every γ > 0, 3.8(d), the definition of regular maps, the Checks and the witnesses of the Conventions; all true.

## Not verifiable

- PressureLawsAndTaggedPacketsPartV and PressureLawsAndTaggedPacketsPartVI have no design, no pull request and no place in the merge order; on the board each is a filing with a triage. So the cited ids (Part V §§2.3, 2.4; Part VI §§1.3, 1.4, 1.5, 1.6, 2.7, 3.9, 3.13) are not confirmed to exist. I compared every use with the text filed for those parts (table above) and with the id tables of their triages, which plan exactly these ids, and found no disagreement.
- PressureLawsAndTaggedPacketsPartIX, the one consumer, has only a filing; its uses were read there.
- The library was read as text and not built.
- Automatic checks set aside as false positives: none. The 38 unresolved lines of the section check are true of the tree as it is.

## Source issues

- none

## For the human reviewers

- Sequencing: both suppliers (PressureLawsAndTaggedPacketsPartV, PressureLawsAndTaggedPacketsPartVI) are filings without designs. The 38 unresolved section citations clear only when those designs exist; if either changes its planned ids, eight `*Needs:*` lines here follow.
- Scope: 3.8(d) (every field) and 1.1(g) (every knife) go beyond the OpenAI library, which has the reference folio in characteristic 0 and the corner knife only; the README proves both extensions in a few lines.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "fe6e8b8cade5837142b639a9ac0d8c6eedc02725", "job": "REV-DESIGN-PressureLawsAndTaggedPacketsPartVIII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
