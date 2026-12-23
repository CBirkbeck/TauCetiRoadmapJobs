<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43516#issuecomment-7997508455 -->
Review (claude) of 26313c8

Verdict: needs_changes

**Source independence:** 15 passages compared with 2 sources (the statements of the eight sections against the seven library files, the four manuscript places, and the comparison sentences of 2.5, 3.6 and 3.7); none shared beyond formulas and two short definitions (at most six consecutive words, in the description of the manuscript's compatible vectors, OAI26RHE line 12933); largest share OAI26lib, about 150 of about 160 locators; contents compared with OAI26lib: a folder of modules with no table of contents; the eight sections correspond to its seven files in the order the `*Needs:*` lines force (1.2 → 2.3 → 2.4 → 2.5 → 3.6 → 3.7 → 3.8, with 1.1 beside 1.2), and the three layers are the roadmap's own grouping: independent.

**Research link:** the triform, tiles and the reference folio are the Lean form of the ternary operation of OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers* (2026), Lemma 3.122 with Definitions 3.123 and 3.124, used in that collection's formal proof of its uniform width bound; README Summary and OAI26RHE pp. 251–253.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the test of published mathematics for the OpenAI library, whose declarations tri.sign, decompose, Compatible.close and Game.folio I opened; the manuscript is an unrefereed preprint. Field: mathematics. Personal mathematics: author OpenAI, no match with the pull request's author. Fit: rests on the family's Parts V and VI and Mathlib's Cramer's rule.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Check "Signs" of 3.8 says that the constant signal 2 is not a sign and has square 4; over a field of characteristic 3 it is the sign −1

   A Check is meant to tell the definition from a wrong one, and this one gives a non-example that is an example for some of the fields the section is about. In the Checks of 3.8 (line 343): "The constant signal 1 and the signal ω ↦ (−1)^ω on Ω = ℕ are signs, of size 0; the constant 2 is not, and has square 4." K is an arbitrary field in this roadmap, 3.8(d) is stated "over every field", and the Check two lines above treats characteristic 3 ("There −2 = 1"). In characteristic 3 one has 2 = −1, so the constant signal 2 takes its value in {1, −1}: it is a sign by the definition of 3.8(a), and its square 4 equals 1, as the law v² = 1 requires. So the sentence asserts something false there. (In characteristic 2 it is true: 2 = 0 is neither 1 nor −1.)

   The smallest change is another non-example that works in every field: "the constant 0 is not, and has square 0 ≠ 1". Tested on the instance: in characteristic 3, and in every field, 0 ≠ 1 and 0 ≠ −1. Keeping 2 with the words "when the characteristic of K is not 3 (there 2 = −1 is a sign)" would do as well, and shows the definition at work.

**Summary.** The finding of the first round is repaired: both headline sentences of the Summary now state what 2.5 and 3.6 prove. One finding remains, in text the repair did not touch: the Check "Signs" of 3.8 says that the constant signal 2 is not a sign, which is false over a field of characteristic 3, a case the roadmap covers and discusses in the Check beside it. There is one small correction and no format note. Everything else I recomputed or opened holds: the eight sampled sections agree with the seven library files and the four manuscript places, and the cited sections of PressureLawsAndTaggedPacketsPartVI now exist in that part's design on the board and state what is used.

## The finding of the first round

**F01 (P2), the two headline sentences of the Summary: repaired.** The decomposition headline now reads "carrying slope labels on two axes whose determinant is at least e^(−512ρ) in absolute value", which is the triangle condition abs(Δ(L.s, R.s)) ≥ γ² of 2.5(a) with γ² = e^(−512ρ). The closeness headline now reads "For a real ρ ≥ 32 and two stencils on two axes, with labels of absolute value at most 3e^(10⁷ρ) whose determinant is at least e^(−512ρ) in absolute value, two interior triples (entries in [0, 0.95], sum 1) whose weighted label means lie within 4e^(−10⁹ρ) of the same two output labels differ by at most e^(−ρ) in each coordinate". The instance that refuted the old sentence (u = (0, 0, 0), v = (0, 0, 1) with s = (1, 0, 0), t = (0, 1, 0)) is excluded: u has sum 0. The two hypotheses the repair added (ρ ≥ 32 and the label bound 3Θ) are the ones the route of 3.6(b) uses; rows for both are in the table below.

The four small corrections and two format notes of the first round are applied as its repair report says: the planned parts are called planned (Conventions and Scope); 2.3 lists PressureLawsAndTaggedPacketsPartV §2.3 and 3.7, 3.8 list 2.3 on their `*Needs:*` lines and in the Dependencies paragraphs; regular maps are in the list "This roadmap owns"; the Check on the product term carries "when 1 ≠ 0 in A"; no word of the process is left in the README (searched); pages are π in 3.8.

The repaired pattern, looked for in the rest of the design: "determinant" occurs with the absolute value or with an exact value everywhere (2.5(a), (b), route, Checks, Locators; 3.6 route). A headline that leaves a hypothesis of its section unstated occurs once more, in the fourth headline (C01).

## C01 — The fourth headline of the Summary leaves ρ unquantified

The headline on the reference folio (line 11) says that every sign has "at budget ρ + 1" a folio, and ρ is not introduced in that sentence; the second and, since the repair, the third headline say "for every real ρ ≥ 32". Section 3.8(d) is stated for a resolution ρ, and its route uses ρ ≥ 32 through 2.5(d). Add "for every real ρ ≥ 32" so that the headline has the hypotheses of the section. I have no instance with ρ < 32 on which the statement fails, so this is a correction and not a finding.

## Adversarial table

Rows for the passages the repair changed or added, for the Checks and witnesses the first round's table has no computed row for, and for the headlines. Values are mine. γ, Θ, ε are the gap, radius and accuracy of ρ. For the routes of 1.1–3.8 I rely on the first round's rows, which carry values; I recomputed those of 2.4, 2.5(b), 3.6(b)–(c) and 3.8(d) and they agree.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 3.8 Check "Signs" | K of characteristic 3; characteristic 2; ℚ | char 3: 2 = −1 ∈ {1, −1}, 2² = 4 = 1; char 2: 2 = 0 ∉ {1}; ℚ: 2 ∉ {1, −1}, 4 ≠ 1 | false in characteristic 3 | R01 |
| 3.8 Check "Signs", proposed non-example 0 | every field | 0 ≠ 1, 0 ≠ −1, 0² = 0 ≠ 1 | holds | R01 |
| Summary, decomposition headline (repaired) | s = (2, 1, 0), γ = 1 | 2.5(b) takes j = 2, shift_2 s = (0, 2, 1), a = b = 1, Δ = −((t_0 − t_2) + (t_1 − t_2)) ≤ −2, abs ≥ 1 = γ² | holds with the absolute value | none |
| Summary, closeness headline (repaired) | u = (0,0,0), v = (0,0,1); labels within 3Θ, abs(Δ) ≥ γ² | first pair excluded (sum 0); in general abs(ζ_0)·abs(Δ) ≤ 8ε·6Θ + 8ε·6Θ = 96εΘ, so abs(ζ_0) ≤ 96εΘ/γ² ≤ e^(−ρ)/2 iff 192 ≤ e^((10⁹ − 10⁷ − 513)ρ); abs(ζ_2) ≤ e^(−ρ) | holds; both added hypotheses are used | none |
| Summary, reference-folio headline | ρ | not bound in the sentence; 3.8(d) asks a resolution | hypothesis unstated | C01 |
| Summary, signs headline; 1.1(d) | x with x² = 1; characteristic 2 | x³ = x; s_p(x) − 3·sel(x, 1) = −2·s_p(x); in characteristic 2 both sides 0 | holds | none |
| 1.1 Check, product term (repaired) | A = 0; 1 ≠ 0 | A = 0: 1 = 0 has every rate; else 1 has rate 0 and not r_p > 0 | holds as reworded | none |
| Conventions, witness for lines | l = (0; 0, 1) | other = (0; 1, 2); away(l, false) = (0; 1, 2), away(l, true) = (0; 2, 1); meet = (0; 0, 1), (0; 0, 2); −meet = (0; 1, 0), (0; 2, 0), first rays 1 and 2 as those of away | holds | none |
| 1.1 Check, thresholds for κ = (0.5, 0.1) | c = 0.7; general knife | 0.6 < 0.7 and 0.3 < 0.4; t + η < 1 and 1 − t + η < 1 iff η < t | holds | none |
| 1.2(b) and Checks | (1, 1); (0.4, 1) | N = 2, labels −2..1, λ_2 = 2 ∈ (1, 3], 4 ≤ 6; y = 2.5, N = 4, labels −1.6..1.2, 8 ≤ 15, λ_4 = 1.6 | holds | none |
| 2.3 Checks | ρ = 32 | 256·32 = 8192; 6e^(16384) ≤ e^(19200); 7·3·2 = 42 ≤ e^8 ≈ 2981 | holds | none |
| 2.4 Checks | a = b = 1, λ = −1, μ = 0.5; ρ = 32 | u = true: (1 − γ) + (−0.5 − γ) = 0.5 − 2γ ≥ −2γ; u = false: −0.5 − 2γ < −2γ; 1200·32 = 38400, 2000·32 = 64000, 3·10¹⁰·32 = 9.6·10¹¹ | holds | none |
| 2.4(b), clipped labels | Spec for (max(κ_0, s_0), max(κ_1, s_1), min(κ_2, s_2)) | (a + b)(min + γ) ≤ (a + b)(s_2 + γ) ≤ a·s_0 + b·s_1 ≤ a·max + b·max, for a, b ≥ 0 | holds | none |
| 2.5(b), three cases | A = s_0 − s_2, B = s_1 − s_2 | case 1: Δ = (s_2 − s_1)(t_0 − t_2) + (s_0 − s_2)(t_1 − t_2); case 2: Δ(shift_1 s, t) = (s_0 − s_2)(t_0 − t_2) + (s_1 − s_0)(t_1 − t_2); case 3: Δ(shift_2 s, t) = −((s_0 − s_1)(t_0 − t_2) + (s_1 − s_2)(t_1 − t_2)) | holds, sign negative in case 3 | none |
| 2.5 Checks | Δ((1,0,0), (0,1,0)); swapped; t = (2x, x, 0); γ = −1 | 1; −1; 3 × 3 determinant with rows (1,1,1), s, t expands to the same six terms; 2x − 2x = 0; 0 < 1 | holds | none |
| 3.6(b), Cramer | σ′ = ζ_0A + ζ_1B, τ = ζ_0C + ζ_1D | σ′D − τB = ζ_0(AD − BC); τA − σ′C = ζ_1(AD − BC); sample: 0.1 and −0.1 | holds | none |
| 3.6(c), label bound | v·s < λ − 4ε; v·s > λ + 4ε | (v·s + 2ε) < λ: both cuts kill; λ + ε < v·s − 2ε: both fix; cover: −3Θ − 2ε ≥ −8Θ | holds | none |
| 3.7 Checks | shares (1/3, 1/3, 1/3), (0.95, 0.05, 0) | 1/3 > e^(−32); third coordinate 0 ≤ e^(−ρ) | holds | none |
| 3.8(a), count and Check | ρ = 32 | 2·10¹¹ + 2·10¹⁰ = 2.2·10¹¹ ≤ 10¹²; 7.04·10¹² ≤ 3.2·10¹³ | holds | none |
| 3.8(d) | characteristic 0, 3, 2 | Σ_π value_π = Σ_t tri_w(E_t.x) = tri_w(v, v, v) = −2·s_p(e v); char 3: (−2)⁻¹ = 1; char 2: v = 1, s_p(1) = 0, (−2)⁻¹ = 0 | holds over every field | none |
| Numbering table | 1.1 … 3.8 | minor ids 1 … 8 | holds | none |

## Duplication, ownership and suppliers

Nothing on main or in an open roadmap pull request states a triform, a corner knife, slope bins, live games or a reference folio (searched by object in the READMEs of main and of the open heads: no match), and the pinned Tau Ceti has none of them. Mathlib at the pin: `Matrix.adjugate_mul` and `Matrix.adjugate_fin_two` (`Mathlib/LinearAlgebra/Matrix/Adjugate.lean`), `Matrix.det_fin_two` (`Mathlib/LinearAlgebra/Matrix/Determinant/Basic.lean`), `Fintype.sum_prod_type` (the additive form of `Fintype.prod_prod_type`, `Mathlib/Data/Fintype/BigOperators.lean`), `Int.ceil` (`Mathlib/Algebra/Order/Floor/Defs.lean`). DispersiveHarmonicAnalysis §2.2 (bilinear Fourier multipliers) is on main and is named for comparison only. TateShafarevichFiniteness, ActivationOfProjectedProductsPartIV and ObstructionToMixing are on main; ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and NoPatchRuleByDiagonalization are open roadmaps. Regular maps (maps that carry admissible sums) are stated nowhere else; the design of PressureLawsAndTaggedPacketsPartVI has maps linear for a stage and no notion of that name, so 1.1(a) is their owner.

Overlap check: read PressureLawsAndTaggedPackets, ArithmeticTensorProductFormulaPartVII, ArithmeticTensorProductFormulaPartIV; nothing shared (their "stage", "selector" and "stencil" are other objects, and the Conventions say so for the words that collide).

Supplier citations. PressureLawsAndTaggedPacketsPartVI now has a design on the board (commit 3fd8c8d), which I read; PressureLawsAndTaggedPacketsPartV is still a filing with its triage.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §§1.3, 1.5, 1.6, 2.7 | headings 1.3, 1.5, 1.6, 2.7 of its design | yes: products of Ge and Le, at most one rate, s_p(1) = 0 (1.3(a), (b), (d)); maps linear for R, Hardy ports, forms, location of an input with a ≥ 0 (1.5(a)–(c)); tracks with T(0, 0) = A; the selector is a form of rate r_p, its regimes above hi and below lo, select(x, 1) = s_p x for positive x (2.7(b)–(d)) | that design fixes a set J of axes and a spindle ι and states the case of seven axes, spindle 6, as 1.5(f) and 2.7(e) |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §§1.3, 1.4, 3.9 | 1.3, 1.4, 3.9 | yes: high cuts at a rate (1.3(e)); slopes, boxes, matching (1.4(b)–(d)); bins for monotone ticks with b − a ≤ e^g, size 65g, hypotheses t_a < s and −r < t_b (3.9(d)) | |
| 2.3 | PressureLawsAndTaggedPacketsPartVI §§1.3, 1.4, 3.9, 3.13 | as above and 3.13 | yes: one cut and a scatter of size 32g with slopes e^(−32g) (3.9(b)–(c)); a difference of sizes a has size a + 1 (3.9(a)); words over another axis keep Mark and commute with high and box (3.13(a)) | |
| 2.4, 2.5 | PressureLawsAndTaggedPacketsPartVI §§1.3, 1.4, 3.9, 3.13 | as above | yes: l forks meet(l, u) and away(l, u) forks −meet(l, u) (1.4(a)); reads chain and keep slopes on lines of other axes (3.13(a)) | |
| 3.6–3.8 | PressureLawsAndTaggedPacketsPartVI §§1.3, 1.4, 1.6, 3.9, 3.13 | as above | yes: a rooted element with Slope(l, a) has its slice at a rate r ≥ 0 in Mark(l, a·r) (1.4(b)); Like gives slice differences in the hue (1.6(a)); act(u) keeps All ports (3.13(a)) | |
| 1.1–3.8 | PressureLawsAndTaggedPacketsPartV §§2.3, 2.4 | no design; ids as its triage plans them | compared with the text filed for it (its §§3, 4): stages, ports, rates, Mark, Slope, hues; watches with positive rooted values, the compact move at −e^(32g), the batch rule n ≤ e^(a−b) | not confirmed as headings |

Dependency check:

```
candidate: PressureLawsAndTaggedPacketsPartVIII is not in the merge order yet; checked as if placed after ZerosOfEllipticLFunctions (the intake inserts it when its design is accepted)
depcheck: 96 roadmaps, 412 edges, 0 problem(s)
```

No UPWARD and no CYCLE line. The section check reports 39 lines, all of one kind, for example

```
UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartVIII/README.md:82: PressureLawsAndTaggedPacketsPartV §2.3: no roadmap has that name
sections: 39 finding(s) against 8155b43d99ca (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

(PressureLawsAndTaggedPacketsPartV §2.3 six times and §2.4 eight; PressureLawsAndTaggedPacketsPartVI §1.3 six, §1.4 five, §1.5 one, §1.6 three, §2.7 one, §3.9 four, §3.13 five.) No CYCLE, HELD, NO-NEEDS or UNSECTIONED line. They are true of the tree as it is: neither part is on main or in a roadmap pull request, and no edit of this README clears them. As in the first round I do not raise them as a finding: the citations are the ones the specification makes, and stating the stage calculus here would plan Parts V and VI a second time. The plan declares no gap and the README has no "must provide" line. Every list of another roadmap's sections on a `*Needs:*` line or in a Dependencies paragraph carries the roadmap's full name and `§§`.

Source independence: 15 passages compared with 2 sources (the statements of the eight sections against the seven library files, the four manuscript places, and the comparison sentences of 2.5, 3.6 and 3.7); none shared beyond formulas and two short definitions (at most six consecutive words, in the description of the manuscript's compatible vectors, OAI26RHE line 12933); largest share OAI26lib, about 150 of about 160 locators; contents compared with OAI26lib: a folder of modules with no table of contents; the eight sections correspond to its seven files in the order the `*Needs:*` lines force (1.2 → 2.3 → 2.4 → 2.5 → 3.6 → 3.7 → 3.8, with 1.1 beside 1.2), and the three layers are the roadmap's own grouping: independent.

Research link: the triform, tiles and the reference folio are the Lean form of the ternary operation of OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers* (2026), Lemma 3.122 with Definitions 3.123 and 3.124, used in that collection's formal proof of its uniform width bound; README Summary and OAI26RHE pp. 251–253.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the test of published mathematics for the OpenAI library, whose declarations tri.sign, decompose, Compatible.close and Game.folio I opened; the manuscript is an unrefereed preprint. Field: mathematics. Personal mathematics: author OpenAI, no match with the pull request's author. Fit: rests on the family's Parts V and VI and Mathlib's Cramer's rule.

## Verified sound

- Sampled sections, 8 of 8, each against the library file at its locator, read at commit 25d68c0 through the sources service. Triform.lean: Interior (entries in [0, 0.95], total 1), Stage.corner = (0.9, 0.01), Stage.tri, tri.sign for positive x with x·x = 1, tri.exclude with 0.95·r_p < d_0, tri.shape, Watch.tri_sum (OAI26lib lines 62–84, 179, 218, 308). Binning.lean: Bounded, Near, mono, keep, flip, clip, Matches.keep, Mesh with n = ⌈rad/step⌉ + 1, edges, short (6·rad/step), bound (3·rad), Game.mesh at 65g, Mesh.cover. Preparation.lean: p ≥ 32, the exponents −256, 10⁷, −10⁹, the three meshes, room, the sizes 600 and 10¹⁰, After, Small, Prepared, after_iff, Small.bound, Prepared.take, the count of lines through an injection into axis × ray × ray, prepare at 2ρ. Separation.lean: the sizes 2000, 3·10¹⁰, 10¹¹, Stencil with 3·radius, Row, Spec, Fence, Sound, Total, Total.trans, shelf, orient, clip, refine_row at 3q with 10⁶q and length 2, separate at q for q ≥ 10¹⁰ρ and a, b ≥ 0. Triangle.lean: det, pick (three cases, the absolute value), Triangle on axes 0 and 1 with gap² ≤ abs(det), Tile with 10²⁵ρ and raw length 4, index_size 2·10¹¹, second at 10¹⁸ρ, decompose at ρ + 1, cut of length 6, Sound.read, fits. Simplex.lean: Pair with 2·10¹⁰, Compatible with 4·eta, cramer, det_small, close, anchor with (1/3, 1/3, 1/3), Near.mark off the spindle, Near.label, post of length 2, Fits.sum, Fits.compatible. Patch.lean: Share, Children, Spare, Patch, value, Replaces, reference, fits, Funded, track, Pages with 10¹², Folio.Sound and Eval with the inverse of −2 and "for all large n", Sign as "1 or −1 at each index", Sign.int at size 0, Sign.sq, Game.folio with CharZero used once, to invert −2. Every declaration named on the eight Locators lines exists in its file.
- Manuscript locators: Lemma 3.122 on p. 251; Definition 3.123, the paragraph after it with K = raw − Σ M_i(0.9), and the start of "Three slots" on p. 252; the rest of "Three slots" and Definition 3.124 with its claim on p. 253 (OAI26RHE lines 12806, 12881, 12886, 12898, 12932, 12944; the running head at line 12915 prints 253 under the page marker 253). The README's descriptions of these passages are accurate. The author flagged no locator as unverified.
- All 25 Checks and the three witnesses of the Conventions evaluated: true and each tests something, except the one of R01.
- The eight `*Needs:*` lines and three Dependencies paragraphs: no cycle, no forward reference, no later roadmap; each lists what its text uses.
- No machine path, pull-request number, LaTeX delimiter, `gap:` token, "must provide" line or word of the process in the README, the plan or the manifest. The plan has 32 targets, which agree with the README's clauses, every prerequisite resolves, and its `gaps` list is empty. The manifest was not changed. A design has no Lean file: this lane does not elaborate, and nothing was elaborated.
- Downstream use: the reference folio (3.8(c), (d); consumer PressureLawsAndTaggedPacketsPartIX), 6 clauses: field K → Mathlib; live game → PressureLawsAndTaggedPacketsPartV §2.4(b) (planned id); resolution → 2.3(a); sign → 3.8(a); Get at ρ + 1 → PressureLawsAndTaggedPacketsPartV §2.4(a), (c); folio with Sound → 3.8(a) with 2.5(a), 3.6(a), 3.7(a).
- Downstream use: decomposition into tiles (2.5(d)), 5 clauses: live game → as above; integer signal of size ρ → PressureLawsAndTaggedPacketsPartV §2.4(a); tiles and Sound → 2.5(a); Total → 2.4(a) with 1.1(f); the count → 2.4(b).
- Downstream use: the identity on signs (1.1(d)), 4 clauses: stage and point → PressureLawsAndTaggedPacketsPartV §2.3(d), (e); positive → §2.3(e); triform → 1.1(a) with PressureLawsAndTaggedPacketsPartVI §2.7; slice → PressureLawsAndTaggedPacketsPartV §2.3(d).
- Filed text: 8 sections compared, with the paragraphs before them (board issue 40984); departures: none. Every clause §1(a)–§8(c) is carried under the same letter with its status; §8(c) keeps its hypothesis of characteristic 0 and "proved in the collection's Lean development", with 3.8(d) beside it; §5(b) is stated for every γ > 0 with the filed case named; the citations of Parts V and VI follow those parts to the ids planned for them; the end goal the filed text opens with is in the first sentences of the Summary. Beyond the filed text: 1.1(g), 2.5(b) for every γ > 0, 3.8(d), the definition and ownership of regular maps, the Checks and the witnesses; all true except the sentence of R01.

## Not verifiable

- PressureLawsAndTaggedPacketsPartV has no design, no pull request and no place in the merge order. Its cited ids §§2.3 and 2.4 are the ones its triage plans; I compared every use with the text filed for it and found no disagreement, but the headings do not exist yet.
- PressureLawsAndTaggedPacketsPartVI is a design on the board, not yet reviewed there; its ids can still move.
- The library's Stage.lean, Form.lean, Knife.lean and the other files behind the statements of Parts V and VI were not opened this round; the library was read as text and not built.
- Automatic checks set aside as false positives: none. The 39 unresolved lines of the section check are true of the tree as it is.

## Source issues

- none

## For the human reviewers

- Sequencing: both suppliers are unmerged parts of the same family (Part V a filing, Part VI a design on the board at 3fd8c8d). The 39 unresolved section citations clear only when those parts exist under the planned ids.
- Scope: 3.8(d) (every field) and 1.1(g) (every knife) go beyond the OpenAI library, which has the reference folio in characteristic 0 and the corner knife only; the README proves both in a few lines.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "26313c8b04910a2da03f2670748a4d4cc1e9830a", "job": "REV-DESIGN-PressureLawsAndTaggedPacketsPartVIII~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
