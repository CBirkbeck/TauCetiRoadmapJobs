<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46346#issuecomment-8090994043 -->
Review (claude) of 9e7825a

Verdict: needs_changes

**Source independence:** 24 passages compared with 3 sources (8 of OAI26TSF, 1 of OAI26BSD, 15 files of OAI26lib), none reproduced; the longest shared run is 11 words of technical vocabulary in difference (6) (OAI26TSF line 17496); largest share OAI26lib, 14 of 27 section locators; contents compared with OAI26TSF Section 13 (OAI26lib is a set of files with no table of contents): independent.

**Research link:** the two headlines are the library forms of Theorem 13.5 and of the test behind Theorem 13.17 of OpenAI (2026), "Finiteness of Tate–Shafarevich groups of abelian varieties over number fields", which that preprint and OpenAI (2026) on Birch–Swinnerton-Dyer use; README Summary and Comparison lines, and OAI26TSF §13 as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection"): it meets the tests of published mathematics, personal mathematics and importance for all three headlines, which OAI26lib carries (Flux/Solver.lean with XTR/Main.lean; Desk/Score.lean with XTR/Music.lean; Leaf/Normal.lean), read at commit 25d68c0. Field: mathematics. No source author matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The sections that define a length category at a scale, its signature and an internal type are cited nowhere, so the carriers of both headlines have no provider in this README.

   Both headlines quantify over "length categories C at G (with any signature)" and over internal index types, and a reader or a scheduler who follows the citations of this README never reaches the definitions of either. The Conventions (Notation from the suppliers) say that length categories at G "are those of HyperfiniteLengthCategoriesPartIII §§2.7, 3.9, 3.12–3.14 and 4.15–4.17", and that internal types are those of "HyperfiniteLengthCategories §§2.5, 3.6–3.8 and 4.9–4.12". In the accepted design of HyperfiniteLengthCategoriesPartIII, §2.7 is detection, rank–nullity and modularity for zones, §3.9 is objects and subobjects, and the definition of a length category at G with signature kx is §2.4 (signatures are §1.2); in the accepted design of HyperfiniteLengthCategories, internal types are defined in §2.4 (germs at bounded support; internal types). Neither §2.4 nor PartIII §1.2 appears in the Conventions, in any `### Dependencies` paragraph, in `## Scope and ownership`, in `## Exact supplier contracts` or in the prerequisites of `design/plan.json`. The filed text (board issue 42163, "Owned elsewhere; notation") cites both: HLC-I §§4–7 for internal types and HLC-III §§4, 7, 9, 12–14 for length categories; by the Numbering convention of this README these are HyperfiniteLengthCategories §2.4 and HyperfiniteLengthCategoriesPartIII §2.4, so two filed citations were dropped. The contract `### From TauCetiRoadmap.HyperfiniteLengthCategories` also lacks §§3.6 and 3.7 (internal maps, ℕˢ, ℤˢ, ℝˢ), which the same Conventions paragraph attributes to that roadmap.

   The smallest change: add HyperfiniteLengthCategories §2.4 and HyperfiniteLengthCategoriesPartIII §§1.2 and 2.4 to the Notation paragraph, to the Dependencies of the sections where the carriers first enter (1.1 and 2.3 at least), to the two contracts and the Scope list, and to the plan's prerequisites; add §§3.6 and 3.7 to the HyperfiniteLengthCategories contract. I tested this on a copy: with "1.1 uses HyperfiniteLengthCategories §§2.4 and 2.5, … HyperfiniteLengthCategoriesPartIII §§2.4, 3.13, 4.15 and 4.16" and "2.3 uses HyperfiniteLengthCategories §§2.4, 3.8 and 4.9, … HyperfiniteLengthCategoriesPartIII §§1.2, 2.4, 2.7, 3.9 and 3.14", the dependency check and the section check still report no problem (this roadmap's own §2.4, Stacks, does not capture the signed citations).

2. **F02** (P2) The Summary states the extraction theorem without the hypothesis G < H, a stronger statement than 2.8 makes or the collection proves.

   The first headline bullet of the Summary is what most readers will take as the theorem. It asks that every power of O receive "at the control scale ledgerD, a vertical arrow from a depth-complete object all of whose windows satisfy P", and concludes Output(P). The statement in 2.8 assumes that O is equipped for P, and equipment (2.5(b)) has three clauses the bullet does not: ledgerD ≤ G, G < H, and depth completeness *at iterCap*. The first follows from the existence of one vertical arrow (2.3(b) has D ≤ G ≤ H), but strictness does not: a vertical arrow allows G = H. The library agrees with 2.5(b): in OAI26lib, X/BaseSpec.lean, the structure Equipped has the field `fine : G < H`, while the structure Vertical of X/Vertical.lean has only `fine : G ≤ H` (OAI26lib line 42). The README itself shows that the difference is real: the identity arrow of the Checks of 2.3 is a vertical arrow with G = H, and the Check "Strictness of G < H" in 2.5 says it "cannot be used in equipment". So the bullet asserts the conclusion for a case (G = H) that neither 2.8 nor the collection's closed term covers.

   The smallest change: in the bullet, write "a length category at a scale H > G" (or "with ledgerD ≤ G < H") and "an object depth complete at iterCap". With that, the identity arrow at G = H no longer satisfies the bullet's hypotheses, as in 2.5.

**Summary.** The design needs changes, for two findings that are each repaired in a few lines. The sections that define the carriers of both headlines (length categories at a scale with their signatures, and internal types) are cited nowhere, although the filed text cites them; and the Summary states the extraction theorem without the hypothesis G < H. Everything else I checked holds: all 14 sampled sections agree with the formal library at their locators, every manuscript locator is right, every supplier clause I opened states what is used, and no computed Check failed. There are six small corrections and five format notes, none blocking.

## C01 — The comparison in 2.3 says the manuscript designates tight cuts "for each of finitely many copies"; the manuscript's range is infinite.

OAI26TSF Theorem 13.5 (p. 350; OAI26TSF line 17478) takes "each number of copies from one through e_.1", and e_j = exp((log d)^j) with d a positive infinite integer (OAI26TSF line 17388), so e_.1 is infinite. The filed text has "for one to e_.1 copies". Write "for each number of copies from one through e_0.1".

## C02 — In the comparison of 1.1 the two Mathlib lemmas are attached to the wrong identities.

The sentence pairs "entry(matrix m) = m and matrix(entry f) = f" with `CategoryTheory.Limits.biproduct.components_matrix` and `CategoryTheory.Limits.biproduct.matrix_components`, in that order. At the pin (Mathlib/CategoryTheory/Limits/Shapes/Biproducts.lean), `biproduct.matrix_components` is `components (matrix m) j k = m j k`, the counterpart of entry(matrix m) = m, and `biproduct.components_matrix` is `matrix (components m) = m`, the counterpart of matrix(entry f) = f. The filed text has them in the right order; exchange the two names.

## C03 — The route of 3.10(c) cites HyperfiniteLengthCategoriesPartIV §2.5(c) for the levelwise comparison, which is clause (f) there.

In the accepted design of HyperfiniteLengthCategoriesPartIV, §2.5(c) defines pieces and §2.5(f) is "the levelwise comparison" (∫F ≤ ∫H from F(t) ≤ H(t) at every t), which is what "the minimising inequality levelwise under the integral" uses. The contract of this README already says "(e)–(f)". Write "§§2.5(f) and 2.6(a)".

## C04 — The route of 1.1(d) calls the isomorphism along a bijection "the fourth item"; it is the fifth.

The list of 1.1(d) reads: X^(I⊔J), X^(I×J), X^(Σ J_i), (X × Y)^I, then X^I ≅ X^J along an internal bijection. The sentence "The internal bijections of the fourth item are those of HyperfiniteLengthCategoriesPartII §5.14(f)" points at (X × Y)^I, which has no bijection. Write "of the fifth item", or name the item.

## C05 — The Dependencies of Layer 3 omit supplier sections that the routes of 3.12, 3.13 and 3.14 cite.

The route of 3.12(b) uses "avg commutes with Σ_i (HyperfiniteLengthCategoriesPartII §§4.11(e) and 4.12(d))", but the Dependencies paragraph gives for 3.12 only "HyperfiniteLengthCategoriesPartII §§3.8, 4.12 and 5.14" (the plan's prerequisites of 3.12 do have §4.11, and so does the filed text). The routes of 3.13(b)–(c) and 3.14(c) use (C1), which the Conventions place in HyperfiniteLengthCategoriesPartII §5.14, and neither 3.13 nor 3.14 lists that section. Add §4.11 for 3.12 and §5.14 for 3.13 and 3.14.

## C06 — The section numbers the filed text gives for the proofs in the later parts are dropped.

The filed text (board issue 42163, §§5, 7 and 8) locates what the later parts prove: flag addition in Part II §7(b), Writes and Carries in Part II §§11 and 26(c), the raw cube in Part III §17(c), Produces in Part IV §19(b), the first half in Part IV §20, the second half in Part VI §16(c) and the composition in Part VI §17. The README keeps the roadmaps' names and drops every number ("flag addition being derived in a later part"; "Both halves, and the composition, are sections of the later parts"), so the one headline whose proof is elsewhere cannot be followed to its proof. Those parts are packages on the board that have no design yet, so their layer prefixes are not fixed; the Numbering convention of this README already has the form that fits: "the section the family cites as §17 of ExtractionOfGaussianFlagsPartVI", in the Comparison of 2.5 and 2.7, in the Status of 2.8 and under Downstream consumers. I count this as a small correction because each citation still names its roadmap as filed.

## N01 — "The filing" is process vocabulary.

"with the filing's differences" (2.5), "The filing's differences" (2.6), "the filing records (6)" (2.8) and "The filing records difference (10)" (2.9) refer to a text a reader of the roadmap does not have. "The differences are" says the same.

## N02 — The *Needs:* lines of the sections do not name the supplier sections.

They read "the sections of HyperfiniteLengthCategories … that the Dependencies of this layer list for this section". The checks accept this and the Conventions explain it, but an implementer of one section has to find its clause in a long paragraph; the signed lists of the Dependencies paragraphs could stand on the *Needs:* lines as they are.

## N03 — The plan for the Lean file lists three clauses that are not headlines.

Conventions (Formal statements) plan, besides the Gaussian hinge functions of 1.2, "the real form of 2.6(c) for a finite index type, the arithmetic of uniform meshes in 3.10(d) and the arithmetic of the key rounding in 3.11(b)". These are auxiliary arithmetic, and the package review will read them as padding. The hinge-moment headline is the one statable headline; the real functions it needs are also the Gaussian case of the planned StandardDistributions section, so decide in which of the two files they are declared.

## N04 — Two planned additions go to the end of StochasticOrders Layer 4.

HyperfiniteLengthCategoriesPartVI plans a section there (expected §4.6) and this design plans the next (expected §4.7); the README says so. The second to be written renumbers its addition and its citations if the order changes.

## N05 — The identity-arrow Check of 2.3 has a counterpart in the manuscript.

OAI26TSF Example 13.7 (p. 351) treats the identity arrow with the diagonal cuts as tight cuts. The Check is in the README's own words and for the library's definitions; a clause in the Comparison of 2.3 would credit the example.

## Questions for the author

- 1.2(d) states real identities for the Gaussian hinge moments (owe(σ, 0) = |σ|/√(2π), tail(σ, 0)² = σ²/2, the scaled exponential bound) in this roadmap, while the planned StandardDistributions section states the general theory and has the Gaussian values only as Checks. Would the values not belong in that section, with 1.2(d) citing it?

## Verified sound

**Gates.** Dependency check: `candidate: ExtractionOfGaussianFlags is not in the merge order yet; checked as if placed after GlobalAndLocalRegisters (the intake inserts it when its design is accepted)`; `depcheck: 154 roadmaps, 802 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)` (no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line); citations of GlobalAndLocalRegisters and SamplingFromExpandingNets were read at the heads of their open pull requests. Elaboration: not available (this lane does not elaborate), and a design has no Lean file.

**Sources (the 14 sampled sections, all of them).** I fetched the 35 files of OAI26lib that the README names beside the cached X/Vertical.lean, at commit 25d68c0, through the sources service (the manifest is unchanged). All 244 declaration names in the README's locators exist as declarations in the files they are given for. Statements compared with the library text, definition by definition: 2.3 with X/Vertical.lean (Band, Tight, Vertical, Window, obj, Live: every clause, including D ≤ G ≤ H, the unit and the width bound); 2.4 with X/BaseSpec.lean (Stack) and X/Stack.lean (power); 2.5 with BaseSpec (Recipient, Equipped, ledgerD, iterCap) and X/Input.lean (NoPort); 2.6 with X/Cert.lean (Temp, indicator, spin, sigma, Cert with zero, box, law, cov, keep_pos, keep_neg), X/Output.lean and X/Lanes.lean (the bound Cloud 689000000); 2.7 with X/FirstSpec.lean (LocStep with 100 ≤ i ≤ 509999900 and Q (i+2), Produces, Writes, Carries with Cloud 685000000 and factor Q 0, Fields), X/Located.lean (all ten fields), X/FlagTransfer.lean, X/Bad.lean and X/Cross.lean (reval_cross, reval_imp); 2.8 with ER/Flux/Solver.lean and the closed term of X/Main.lean; 2.9 with ER/Flux/Template.lean, ER/Desk/Concert.lean and ER/Desk/Score.lean (Forwards, Reads with 1 ≤ dim V, penalty ≤ dim V/100, C′ at receipt, dim W = 1; SheetMusic with receipt ≤ G); 1.1 with ER/HX/Matrix.lean (entry_comp) and RC/Harp/Arity.lean (small_reps, sum_reps); 1.2 with RC/Leaf/Normal.lean (owe, tail, tail_le, tail_lip, tail_scale, tail_exp) and RC/Leaf/NormalResidue.lean (htail_ui, rtail_ui); 3.10 with RC/Flags/Mesh.lean (HasMesh, line_mesh with 0 ≤ r, uniform_mesh with a ≤ b and 0 < n, mesh_spec, mesh_card); 3.11 with M/Grid.lean (step, limit, price, halfGrid, grid, count, note, find with the natural floor, finds, found, test_of_exp with Cloud 590000000, play, round, spin_eq, round_play, exact_play) and M/Write.lean (id_decode); 3.12 with M/Audition.lean (queue, queue_card, Trial, permitted, ideal, hear, report, defect, charge, fine, test_le, fine_le) and M/Stack.lean (fine_put); 3.13 with M/Tune.lean (shake_tail with the constant 40, Close, shake with 80, shake_avg) and M/Lift.lean (printed_lift); 3.14 with M/Echo.lean (portion, priceTag, hear_calc), M/Read.lean (Plays, plays_of_fine, read) and X/Music.lean (transcript, reads, sheet_music). No statement of the README differs from the library's.

Manuscript locators, read in the extractions with the printed page in the running head: OAI26TSF Section 13 (p. 348, line 17357), Definition 13.2 and Definition 13.3 (p. 349, lines 17394 and 17413), Theorem 13.5 (p. 350, line 17455), Definition 13.6 (p. 351, line 17500), Section 13.2 (p. 352, line 17534) with five numbered steps and Sections 13.2.1–13.2.9 ending on p. 382 (line 19078), Theorem 13.17 (p. 383, line 19114), Section 7.3 (p. 130, line 6413; "strict" at line 6536); OAI26BSD Definition 3.63 (p. 87, line 4263), with lists of ⌈d^.000003⌉ packets. The differences (1)–(3) and (5)–(10) describe the manuscript correctly; (4) is C01.

**Library names at the pins.** Mathlib: `ProbabilityTheory.gaussianReal`, `integral_id_gaussianReal`, `variance_id_gaussianReal`, `mgf_gaussianReal`, `gaussianReal_map_neg` (Mathlib/Probability/Distributions/Gaussian/Real.lean); `MeasureTheory.eLpNorm_add_le` (…/LpSeminorm/TriangleInequality.lean); `MeasureTheory.eLpNorm_le_eLpNorm_of_exponent_le` (…/LpSeminorm/CompareExp.lean, for a probability measure); `Real.add_one_le_exp` (Mathlib/Analysis/Complex/Exponential.lean); `Fintype.sum_sum_type` (additive form of `Fintype.prod_sum_type`, Mathlib/Data/Fintype/BigOperators.lean); `Finset.sum_sigma` (…/BigOperators/Group/Finset/Sigma.lean); `Finite.exists_max` (Mathlib/Data/Fintype/Lattice.lean); the four `CategoryTheory.Limits.biproduct.*` declarations (…/Limits/Shapes/Biproducts.lean). Tau Ceti: `TauCeti.Probability.integral_abs_gaussianReal` and `integral_abs_sub_pow_gaussianReal` (TauCeti/Probability/Distributions/Gaussian/Moments.lean), `MeasureTheory.Integrable.integral_max_sub_zero_eq_integral_measureReal_Ioi` (TauCeti/MeasureTheory/Integral/LayerCake.lean). All exist with the statements the README gives.

**Supplier citations resolved** (accepted designs on the board for the HyperfiniteLengthCategories family; open heads for SamplingFromExpandingNets and GlobalAndLocalRegisters; main for StandardDistributions, StochasticOrders, MeansMajorizationAndDiscreteInequalities). Opened and found to state what is used: HyperfiniteLengthCategories §§2.5, 3.8(c), 4.9, 4.11, 4.12(e); PartII §§1.1, 1.2(c)–(e), 2.6(a)–(b), 2.7(c)–(d), 3.8(a), (c)–(f), 4.10(b), 4.11(b), (d), (e), 4.12(a), (b), (d), 5.14(a)–(d), (f) (the facts (C1)–(C4) and log 2 ≤ 1 are there, clause for clause); PartIII §§1.1, 2.7, 2.22(c), 3.13(a)–(c), 3.14(a), 4.15(c)–(d) with its Check on the empty index, 4.16(b)–(d), 4.17(d); PartIV §§1.1(a), 1.2(a), 1.3, 1.4(d)–(e), 2.5(e)–(f), 2.6(a), 2.7(e), 3.8(d), 3.9, 3.10(d)–(e); PartVI §§1.2(b), 2.5(d) (tail(X, Y, a)² + tail(Y, X, −a)² = d(shift(X, a), Y)²), 2.7(a), 3.8, 3.9(d), 3.10(a)–(b), 4.11(b), 4.12(d), 4.13(d)–(e), 4.14(a) (through(a, b) = (a.hi, b.lo ⊔ a.hi), dim obj(through(a, b)) = D(b.lo, a.hi)); SamplingFromExpandingNets §§1.1, 1.6(a)–(c); GlobalAndLocalRegisters §4.11; StandardDistributions §1.10 (absolute moments, E|X − m| = √(2v/π)); StochasticOrders §4.1 (stop-loss form, antisymmetry on integrable laws) and the Checks after §4.5 (1/√(2π) ≈ 0.39894); MeansMajorizationAndDiscreteInequalities §6.1. Exceptions: R01, C03.

**Planned additions.** Both `gaps` entries name a supplier on main and a layer it has (StandardDistributions "Layer 1: complete the elementary theory of existing distributions", last unit §1.12, so §1.13 is free; StochasticOrders "Layer 4: Convex-type orders and martingale couplings", last unit §4.5). Both are stated for a general real random variable, respectively general laws, and are listed in the contracts as sections the package adds. Neither is stated on main, in the pinned libraries or in an open roadmap (searches for hinge moments, partial moments and stop-loss transforms of a degree found nothing). Both statements are true: see the table.

**Adversarial table.**

| statement | instances tried | values computed | result |
| --- | --- | --- | --- |
| 1.1(b) composition of entries | f = [[0,1],[0,0]], g = [[0,0],[1,0]] | Σ_j g(k,j)f(j,i) = [[0,0],[0,1]]; the other order gives [[1,0],[0,0]] | Check true, tells the orders apart |
| 1.1(c) repetitions | k ≡ 0; I = {i₀}, k = 3 | 0 = 0; 3·f(i₀) on both sides | true |
| 1.2(a) bounds | σ = 1, a = 0 | 0.39894 ≤ 0.70711 ≤ 1; tail ≤ e^(0+1) = 2.71828 | true |
| 1.2(a) exponential bound | general | E max(σx+a,0)² ≤ E e^(2σx+2a) = e^(2a+2σ²) | true |
| 1.2(d) values | σ = −2, a = 0 | owe = 2·E max(−x, 0) = 2/√(2π); tail² = 4/2 | true, also for σ < 0 |
| 1.2 Check, tail(1, −1) | t = 1 | (1+t²)Φ̄(t) − tφ(t) = 0.317310 − 0.241971 = 0.075339; root 0.27448 | true |
| 1.2(c) | b = 1, σ = 1, a infinite; a = b | e^x ≤ 1/(1 − x), x = −a + 1 → infinitesimal; at a = b: 0.27448·b, not ≺ b | true; b ≺ a needed |
| 1.2(c), rtail, b g-tiny | val σ ≼ b | σ = 0, htail(0, −val a) = max(−val a, 0) = 0 | true |
| 2.3(d) | slack(a) = slack(b) = 0, slack(a⊓b) = x, slack(a⊔b) = y | val y ≤ −val x ≤ \|val min(x, 0)\| tiny; val y ≥ val min(y, 0) tiny | true; fails for (0, 0, 0, 1) without submodularity |
| 2.3 Check, identity arrow | a = (u,u) ≤ b = (w,w) | dim w − dim u = D(w, u); through = (u, w) | width bound an equality |
| 2.3 Check, pass(a) = a.hi | a = (⊥,⊥), b = (⊥,⊤) | dim V against D(⊥, ⊥) = 0 | bound fails, as stated |
| 2.5(c) size of the clock | q = v(ledgerD)²; q = Q_509999999 | v ≤ q, q ≤ v²; Q_510000000 > Q_509999999ⁿ for all n | first meets, second fails |
| 2.6 normalisation | I = {1,2}, v = (1,0), w = (0,1); I = {1} | √(2 log 2) = 1.17741; √(log 2) = 0.83255 | true |
| 2.6 (law) on the diagonal | v = w; dim V = 0, a = 1; f > G | left = max(res a, 0)², right max(a, 0)²; 0 against 1; 0 against a² | certificate needs dim V > 0, f ≤ G |
| 2.6 zero family | v = 1_({i}), w = 0, a = 0 | 0 against (log 2)/2 = 0.34657 | not a certificate |
| 2.6 Remark | a = 0, both orders | σ²/2 + σ²/2 = σ² | true |
| 2.6(d) | \|I\|ₕ = 1, n slots | 2^(n·2) = 4ⁿ; exponent ≤ 2·Slack_690000000·Qᵏ ≤ Slack_690000000² ≤ Slack_689000000 | true |
| 2.7 apart, bad | three lines in a plane | apart 0 and 2; bad 0 with c = ⊤, 1 with c = ⊥ | true |
| 2.7(g)(ii) Check | weights ε, 1; f = (1, 0); g = (1/ε, 0) | ∫f = ε, ∫g = 1 | bound on g needed |
| 2.8 against the Summary | identity arrow, G = H | vertical arrow, not equipment | R02 |
| 2.9 forwarding Check | two lines against one line | lengths 1/2 = 1/2; meets 0 against 1/2 | not forwarded |
| 3.10(d) | (0,1,3/10); (0,1/5,3/10); a = b | n = 4, width 1/4 ∈ [3/20, 3/10], 5 ≤ 16/3; n = 1, width 1/5; n = 1, no cell | true |
| 3.11(a)–(b) | k = 2·halfGrid; x = 0, ±1, 1/3 | −Q + 2Q = Q; (x+limit)/step = count/2 + x·Q_508500000; ⌊Q_508500000/3⌋·step ≤ 1/3 | true |
| 3.12(a) queue | \|I\|ₕ = 2, m = {1} | 2 ≤ 1 + 4 = 5 ≤ 2e⁴ = 109.2 | true |
| 3.12(b) | I′ empty | 0 ≤ 0 | true |
| 3.13(a) | X = c(S), Y = c(−S), a = S, shifts ±Δ, b = S + Δ | (3S+3Δ)² − (3S)² = 18SΔ + 9Δ² ≤ 27SΔ ≤ 40SΔ; route: 4Δ·10S | true |
| 3.13(c) charge | printed sheet | price·(accuracy-tiny) < 1, so charge ≤ 0; unpermitted trial −dim V | true |
| 3.14(a) | constant flags, dim 1 | one tile of portion 1; max(x − y + c, 0)² and (x − y)² | true |
| 3.14(c) | fine ≤ dim V/100 | \|defect\|/dim V ≤ 1.01/Q_502925000, precision-tiny | true |
| 3.14(e) | (law) for a book | trial (off, find a, 1, round v, round w); errors step (accuracy-tiny) and precision-tiny | route complete |
| StandardDistributions addition | Gaussian; Rademacher | h₁(1,0) = 0.39894, h₂(1,0) = 0.70711; 1/2 ≤ 1/√2; max(y,0)ᵖ ≤ e^(py) | true |
| StochasticOrders addition | N(0,1) against Rademacher, n = 2 | t = 0: 1/2 and 1/2; t = 1: 0.07534 and 0; Φ_k′ = −kΦ_(k−1) | true; one threshold does not suffice |
| Constants | order of the ten scales | 100 < 502900000 < 503000000 < 509999900; Slack_600000000 > Q_509999999ⁿ; Slack_0 = Q_510000000 | locPrice < precision < accuracy < locTier < receipt < ledgerD |
| Temperatures | g = (1 2 3), v = 1_({1}) | spin(g, v) = 1_({2}); the other convention 1_({3}) | convention pinned |

Downstream use: the extraction theorem (2.8, the filed headline), 9 clauses: scales G, H → HyperfiniteLengthCategoriesPartII §1.2; length categories C at G and E at H with their signatures → no provider cited (R01; HyperfiniteLengthCategoriesPartIII §§1.2, 2.4); object O → PartIII §3.9; recipient P → 2.5(a); dim O = 1 and id + id injective → PartIII §§3.9, 3.12, 3.13; clock and port → SamplingFromExpandingNets §§1.1, 1.6, with ledgerD → PartII §5.14; equipped → 2.5(b), with vertical arrows and windows 2.3, powers 1.1(a), small types PartII §2.7(d), depth completeness GlobalAndLocalRegisters §4.11; Output(P) → 2.6(b); ray certificate → 2.6(a), with htail 1.2, tail and d of flags PartVI §3.10, lanes, menus, sew, relay PartVI §4.13(e), box PartIV §1.2, avg PartII §4.12(d).

Downstream use: the stackable test (2.9(e), proved in 3.14(e)), 6 clauses: scale G ≥ receipt → PartII §§1.2, 5.14; length category C at G → no provider cited (R01); concert and book → 2.9(b); template → 2.9(a), with testable types HyperfiniteLengthCategories §3.8, products and isomorphisms PartIII §§3.13, 4.15, residue sums PartII §4.12(b), Output 2.6(b); forwarding → 2.9(c); reading → 2.9(d).

Downstream use: Gaussian hinge moments (1.2), 4 clauses: γ → Mathlib `ProbabilityTheory.gaussianReal`; the real bounds → the section planned at the end of StandardDistributions Layer 1; transfer → HyperfiniteLengthCategories §2.5 (internal types: R01); ≼, ≺ and residues → PartII §§1.1, 2.6.

In Lean: a design has no `Suggested.lean`; the plan for it is N03.

**Duplication and overlap.** No roadmap on main or open states ray certificates, the stackable test, hinge moments or stop-loss transforms of a higher degree; the pinned Mathlib and Tau Ceti have none of them (the degree-one layer-cake formula and the Gaussian absolute moments are cited, not restated). 1.1 is compared with Mathlib's finite biproduct matrices and is not an instance (internal index types). No open pull request changes this roadmap, drops an id it cites, or is a second copy.

Overlap check: read SamplingFromExpandingNets, SamplingFromExpandingNetsPartII, RestrictionSpacesOfStations, GlobalAndLocalRegisters; nothing shared (clocks, nets and ports are owned by SamplingFromExpandingNets §§1.1, 1.6 and depth completeness by GlobalAndLocalRegisters §4.11, and both are cited here, not restated).

**Organisation.** The three layers are tools, statements and the proof of the test, an order the dependency lines force (2.4 needs 1.1; 2.6 needs 1.2; 3.11–3.14 need 2.6 and 2.9). The manuscript's Section 13 runs: criterion and theorem, proof in nine subsections, joint selection; no run of this README's sections maps onto it.

Source independence: 24 passages compared with 3 sources (8 of OAI26TSF, 1 of OAI26BSD, 15 files of OAI26lib), none reproduced; the longest shared run is 11 words of technical vocabulary in difference (6) (OAI26TSF line 17496); largest share OAI26lib, 14 of 27 section locators; contents compared with OAI26TSF Section 13 (OAI26lib is a set of files with no table of contents): independent.

Research link: the two headlines are the library forms of Theorem 13.5 and of the test behind Theorem 13.17 of OpenAI (2026), "Finiteness of Tate–Shafarevich groups of abelian varieties over number fields", which that preprint and OpenAI (2026) on Birch–Swinnerton-Dyer use; README Summary and Comparison lines, and OAI26TSF §13 as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection"): it meets the tests of published mathematics, personal mathematics and importance for all three headlines, which OAI26lib carries (Flux/Solver.lean with XTR/Main.lean; Desk/Score.lean with XTR/Music.lean; Leaf/Normal.lean), read at commit 25d68c0. Field: mathematics. No source author matches the pull request's author.

Filed text: 14 sections and the preamble compared; departures: R01 (two citations dropped); small, as corrections: C01, C02, C06.

## Not verifiable

- Elaboration: not available in this lane, and the design has no Lean file.
- The proofs in OAI26lib were read as text, not built; "proved in the collection's Lean development" is carried as filed.
- Of the 36 library files, 13 were checked for the existence of every cited declaration and for one to three statements each, not line by line (HX/Biprod, Flags/Cell, Flags/Steps, Flags/Round, Music/Write, Music/Stack, Music/Lift, Music/Echo, Music/Read, XTR/Stack, XTR/Sigma, HX/Matrix, Harp/Arity).
- MetricPoincareInequalities §1.1(a) (compared only) was not opened; I relied on the comparison in SamplingFromExpandingNets §1.6, which I read.
- One search of the open pull requests (stop-loss transforms of a degree, first wording) ended in a tool error on one head; a second wording completed with no match.
- The later parts (ExtractionOfGaussianFlagsPartII to PartVI) and the consumers VerticalFluxReduction and RestrictionToSynchronizedIntervals are packages on the board with a filed text and no design; what the README says of them was compared with this roadmap's filed text and with the citations of this roadmap in their filed texts, not with a design.

## Source issues

- none

## For the human reviewers

- Licence: the README's definitions and its declaration names follow the files of openai/math, lean/OAI, at commit 25d68c0; the repository's licence is Apache-2.0 with an unfilled copyright line, and the Lean files carry none (filed text, "Licence class of the sources").
- Sources of the additions: the two sections planned for StandardDistributions and StochasticOrders cite no published source; each is derived in its route from Mathlib, StandardDistributions §1.10 and StochasticOrders §4.1. Neither is a headline of this roadmap.
- All three sources are machine-written and unrefereed, as the README says; the scope rests on the maintainers' decision named in the `Scope:` line.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "9e7825a06b148bdb839b3163c3df803b1a0b0e77", "job": "REV-DESIGN-ExtractionOfGaussianFlags", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x66"} -->
