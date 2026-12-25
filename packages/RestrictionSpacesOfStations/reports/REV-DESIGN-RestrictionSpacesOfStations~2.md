<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45063#issuecomment-8075538837 -->
Review (claude) of 0f1cd90

Verdict: accepted

**Source independence:** 13 passages compared with 4 sources, one close paraphrase (C02), none copied; largest share OAI26lib, named on the Locators line of 19 of the 21 sections (the two manuscripts on 12); contents compared with the library's folders (RankCircuits Square, Glaze, HX, Lens, Flow; EllipticRank HX, QBar) and with the manuscript's order: independent.

**Research link:** the vocabulary of the restriction spaces of OpenAI (2026), *Finiteness of Tate–Shafarevich groups* §16.1, which OpenAI (2026), *On the Birch and Swinnerton-Dyer Conjecture* §3.4.1 extends to internal number fields; their formal assemblies use the family's headline; from the README's Summary, OAI26TSF §§7.5.5, 10.2.1, 16.1 and OAI26BSD §3.4.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the published-mathematics test fails (two unrefereed OpenAI preprints and their library) and is met for what the OpenAI library carries, verified file by file; field: number theory and lattice theory; no cited author matches the pull request's; the three classical additions rest on Mathlib and Conrad's notes.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: the three repairable findings of the first round (F02, F03, F04) are repaired, the four small corrections and the format note are applied, and the statements of the fifteen sampled sections, recomputed and read against the collection's library file by file, are what the library and the suppliers state. The first round's F01 (three family suppliers have no roadmap text yet) was answered "not actionable in this package" with a reason that is correct, so it is settled here and left to the humans who decide the order of acceptance; it is not raised again. There are four small corrections and two format notes, none blocking.

## C01 — The Check of 3.13 "Lucid but not whole" speaks of the zone ⊤ of a wire, and the zones of a wire need not have a greatest element

An implementer who writes this Check down looks for a top zone of a wire and finds none in the supplier: the zones of a wire form a lattice with a least element only. The collection's library says so at the definition this Check illustrates (ER/HX/Lucid.lean, the docstring of `Whole`: the greatest numerator is asked "since no greatest zone is assumed globally", in my words), and the family's supplier for zones gives the order "with least element ⊥" and no ⊤ (HyperfiniteLengthCategoriesPartIII, its section on zones and their lattice, clause (a), as filed on the board). Where a wire happens to have a greatest zone the Check is true as written.

The smallest change, in the Check (line 476) and in the Examples of Layer 3 (line 481): "For zones U < V of a wire A, the object (A, num = U, den = 0) is lucid and not whole, since the zone V does not lie below num." This instance needs no top zone and separates the two notions as before.

## C02 — The comparison sentence of 5.19 follows two consecutive sentences of the manuscript clause by clause

In the Locators paragraph of 5.19 (line 653), the sentence after "Comparison: M2 §7.5.5 (p. 160), after the separation axiom:" tracks OAI26TSF lines 7986–7989 in order (shear proof of supermodularity, kernels are intersections, subtract from the right-hand side, excess of the local intersection over the reduced global one), with seven consecutive words shared ("right hand side of the supermodular inequality"). It is one attributed sentence of a comparison, and the first round treated the same pattern in 2.9 as a small correction, so I do the same; but it is the one passage of the README that is nearer to a source's wording than to the roadmap's.

In the roadmap's own terms it could read: "there the separation axiom is used through the shear, where ker and image become ⊓ and ⊔, and the rebate becomes a correction to supermodularity: summed over a test, the dimension of red_p U ⊓ red_p V minus that of red_p(U ⊓ V); for f = id this is the term of (b) at p." The last clause is already in the text and is the mathematical content.

## C03 — The Mathlib contract says that Mathlib's chosen integral basis is "compared in 1.4", and the comparison stands in 1.21

In "From Mathlib" (line 717) the entry for `NumberField.basisMatrix`, `NumberField.inverse_basisMatrix_mulVec_eq_repr` and `NumberField.house.basis_repr_norm_le_const_mul_house` ends "compared in 1.4". Since the classical half moved to a section of its own, the sentence that makes this comparison is the closing paragraph of 1.21 (line 267); 1.4 no longer mentions these declarations. Write "compared in 1.21".

## C04 — The Summary states the family's headline without its third clause

The Summary (line 3) gives the headline of RestrictionSpacesOfStationsPartVI as: some printing gives hoisted plates "satisfying the nine pages and the gauge law". The filed text (board issue 41560, Scope) states three clauses: the nine pages, the gauge law, and an air satisfying the air page; the README's own list of consumers names the air page for Part II. A reader of the Summary alone takes the headline to be shorter than it is. Add "and carrying an air that satisfies the air page" (or say "among them" if brevity is preferred).

## N01 — Three more words of this roadmap have another meaning in a supplier or neighbour and are not in "Words with other meanings"

gap (here gap_m(x, y) of decks; ActivationOfProjectedProducts §4.10 has gap(A, v) of a foot), roll (here ρ_t; PressureLawsAndTaggedPacketsPartIV §2.2 has rolls of reels) and kernel (here of a deck along f; SimultaneousArithmeticRealizationPartIV §2.4 has the kernel of a packet). The list already handles kit, station, gauge, quote and packets in this way; one clause each would complete it.

## N02 — The `detail` fields of two `gaps` entries of the plan narrate the process

The entries for 1.20 and 1.21 in `design/plan.json` say how the two statements came to be placed in this roadmap; that is fine in a plan. The README's sentences for the same fact are timeless ("It belongs, as an addition, with …"), and the package should keep them so.

## Verified sound

**The first round, finding by finding.**

- F01 (three family suppliers have no roadmap text and no place in the merge order): answered "not actionable in this package", the reason being that it asks for a decision on the order of acceptance that no edit of the package can make. I checked the reason: HyperfiniteLengthCategories and its Parts II and III are still filed targets with a triage report and nothing else on the board, in no open pull request, not on main and not in the merge order; with the sign restored the 62 citations cannot resolve, and nothing the design could state in their place is smaller than three roadmaps. The reason holds, so the finding is settled and not re-raised. What I could check of it I did: the numbering the design expects of the three (major id the layer, minor id the filed section number) agrees with the layers of their filed texts (Part I §§4–7 in its Layers 2–3, §§9–11 in Layer 4; Part II §§1, 2 in Layer 1, §§6, 7 in Layer 2, §9 in Layer 3, §12 in Layer 4; Part III §§1, 2 / 4, 6–8 / 9, 10, 12–14 / 15, 17 in Layers 1–4), and the clauses the routes use are there (list under "Cross-roadmap citations" below).
- F02 (bare citations of SimultaneousArithmeticRealizationPartII): repaired. "*Needs:* PressureLawsAndTaggedPackets §§1.7 and 1.8; PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2; SimultaneousArithmeticRealizationPartII §§1.1 and 1.2." (4.14); the same sign on 4.15, "§1.1" on 4.16, and in the Dependencies of Layer 4. The Conventions now keep the bare form for "these three roadmaps" only.
- F03 (4.14(c), (d) without the flow laws): repaired. "(c) Under the flow laws: gap_m(x, 0) = ent x; …", "(d) Under the flow laws, for x full and m ≥ 1: …", and (a) opens "Here rank and ent are those of PressureLawsAndTaggedPacketsPartV §1.2, which defines them … for a flow that satisfies the flow laws." The pattern elsewhere: 4.14(b), 4.15(b) and 4.16(b) say "under the flow laws"; 4.14(e), 4.15(c) and the second half of 4.16(b) ask a good flow, which includes them; the Checks of 4.14 and 4.15 and the Examples of Layer 4 now say it. The one clause kept without the laws, the comparison of gaps under y ≤ z, is the one lemma the library states with the laws omitted (RC/Flow/Rebate.lean, gap_le_of_dom), and 4.16(a) (reflexive, transitive) stands before the laws in RC/Flow/Marginal.lean as well.
- F04 (the two classical halves as clauses): repaired. "### 1.20 The row-sum size of a matrix over a number field" and "### 1.21 Coordinates in a basis against conjugates; the regular representation" stand at the end of Layer 1, each with statement, route, Needs, status, Checks and the sentence on where it belongs; 1.1(c) and 1.4(b) recall them; "1.1 needs 1.20 … 1.4 needs 1.21 … 1.21 needs 1.20" in the Dependencies; the plan's two entries name sections 1.20 and 1.21.
- C01–C04 and N01: applied. "*A constant 1 fails in the Hartley step.* … √2 would do"; "The regular representation R of K in the basis ω is Mathlib's `Algebra.leftMulMatrix`"; "where lengths scale by the width of a bar under reduction and splitting a bar at an interior point yields a short exact sequence whose subobject is the later part"; "and, for the classical comparison and the Checks only, ClassicalArithmeticCompletion §§3.4 and 3.41 and …"; the words "the filed text" occur nowhere in the README.

**Checks run.** Dependency check: "RestrictionSpacesOfStations is not in the merge order yet; checked as if placed after SimultaneousArithmeticRealizationPartII (the intake inserts it when its design is accepted)"; "depcheck: 138 roadmaps, 680 edges, 0 problem(s)"; no UPWARD or CYCLE line. Section check: citations of roadmaps not on main were read at the heads of the open pull requests that add PressureLawsAndTaggedPackets (4300cfd), PressureLawsAndTaggedPacketsPartV (aa68aba) and SimultaneousArithmeticRealizationPartII (31ebd7a); "sections: 0 finding(s) … (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)". This lane does not elaborate Lean, and a design has no `Suggested.lean`; steps 6 (Lean form) and 7 (padding probe) have nothing to run on.

**Adversarial pass** (the fifteen sampled sections, the Summary's headlines, the sections the repairs changed, the planned addition; values computed in this round).

| Statement | Instances | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a), (b) | A with no rows; x = 1/2, A = (2) over ℚ | N = 0, rowHt = log max(1, 0) = 0; rowHt((1)) = 0 ≤ logHouse(1/2) + rowHt((2)) = 0 + 0.693 | holds; log⁺ clips | none |
| 1.1(b) sum law | A = B = (1) | 0.693 ≤ 0 + 1; route gives the constant log 2 = 0.693 ≤ 1 | holds | none |
| 1.2(b) sum | a clears A at r, b clears B at s | rowHt(b(aA) + a(bB)) ≤ max(logHouse b + r, logHouse a + s) + 1 ≤ r + s + 1, since logHouse b ≤ s, logHouse a ≤ r | holds | none |
| 1.2 Check | A = (1/2) over ℚ | b ∈ 2ℤ ∖ 0; b = 2: logHouse = 0.693, rowHt((1)) = 0; rowPrice = 0.693 > rowHt(A) = 0 | integrality needed | none |
| 1.2(c) | α empty | every real qualifies; sInf = 0 by `Real.sInf_of_not_bddBelow` | nonempty needed | none |
| 1.3(c) | d = 3, A = (0.4), B = (0.3), both 0-guarded | dA − ⌊dA⌉ = 0.2 (weight 1 ≤ e⁰); ⌊1.2⌉⌊0.9⌉ − 3⌊0.36⌉ = 1 − 0 = 1 ≤ e^(log 3 + 3); ⌊2.1⌉ − 1 − 1 = 0 | holds | none |
| 1.3 Checks | (1/n, …, 1/n); u < 0 | weight sum n = e^(log n); nonzero entry weighs ≥ 1 > e^u | holds | none |
| 1.4 Checks | ℚ(i), b = (1, i) | H = [[1, 1], [1, −1]], H² = 2·1, H′ = H/2; scaleCost = 2 + log 2 + log 2 = 3.386; har_id(1 + i) = 2 > 1.414 | holds | none |
| 1.4 Locators, d = 6 | library: cost 10(1 + log n)² + R_K, bound 11x², x = scaleCost ≥ 2 | 11 ≤ 2⁴ = 16, so 11x² ≤ x⁴·x² | as the library proves it | none |
| 1.6(b) | a = 2, b = 3, t = 1/2 | ℓ = 0.4055, μ = 0.2027, ν = 0.0833; 0.0676 ≤ 0.0833 ≤ 0.1014; self = 0.0665 ∈ [0.0208, 0.25]; m(3) = 2 ∈ [1.5, 2.5) | holds | none |
| 1.6(c) | same slot, cell (2.2, 2.8) | μ_s = 0.1206, ν_s = 0.0487; 0.3 ≤ 0.3376; 0.2653 ≤ 0.3; 0.1071 ≤ 0.1206 ≤ 0.1364; 0.1206 ≤ 0.15 | holds | none |
| 1.6 Check, clipping | s = ((1, 2), 1), (l, r) = (0, 3) | log clip 3 − log clip 0 = log 2 − 0 = μ | holds | none |
| 1.7(a), (c) | the library's roof of settings | fields (h, r, bar, primes, primes); u < r from "bar moderate at r, 1 ≺_v(u) bar" and moderation passing to larger scales | holds | none |
| 1.7 Check | dg = 2, one lane, n = N | ent = 2N, area = 2N² | holds | none |
| 1.20 | A = (1, i), B = (1, 1)ᵀ; identity on ∅ | N(AB) = N((1 + i)) = 1.414 ≤ 2·1; N(1) = 0 on ∅, 1 otherwise | holds | none |
| 1.21 | ℚ(i), ω = (1, i); a = 1 + i; A = (1, i), x = (1, 1) | ‖Ω‖ = 2, ‖Ω⁻¹‖ = 1; R(1 + i) = [[1, −1], [1, 1]], bound 2·1.414 = 2.83 ≥ 1; Ax = 1 + i, coordinates 1 ≤ 1·2·2·1 = 4 | holds | none |
| 2.9(a) | (ℤ/p³)², t = 1; t ≤ 0; t ≥ B | U ⊓ Ker₁ = p²X = ρ₂(U), length 2; both sides 0; both sides U | holds for all t | none |
| 2.9(b) concavity | ℤ/p ⊕ ℤ/p³ at (a, x, b) = (1, 2, 4) | (4 − 2)·2 + (2 − 1)·4 = 8 ≤ (4 − 1)·3 = 9 | holds | none |
| 2.9(b) route | minimiser y of φ, 2y ≤ a + b | φ(2y − a) + 0 ≤ 2φ(y) and φ(y) ≤ φ(2y − a) give φ(y) ≥ 0 | sound | none |
| 2.9(c) | 0 < s < B, U ≤ ρ_s(U) | depth(s) = 0, depth(B) = dim U, s·dim U ≤ B·0 | holds | none |
| 2.9(d) | ℤ/p ⊕ ℤ/p⁵, B = 3, m = 2, s = 1 | ℓ = 6, ℓ(pM) = 4 ≥ 4, p³M ≠ 0: not free | ρ_B(U) = 0 needed | none |
| 2.10(a) | (x, y) ↦ x on (ℤ/p²)², U = X, t = 1 | depth of image = 1; leak(X, ker f ⊔ pX) = 4 − 3 = 1 | holds | none |
| 2.10(c), (e), (f) | same map; U = ℤ/p² ⊕ 0 in X; ℤ/p³ → ℤ/p³/p | kernel free (2, 1) = (2, 2 − 1); summand of dim 2·1 free (2, 1), while X[p] (dim 2) has no complement; quotient free (1, 1) | holds | none |
| 3.11(a) | k², p first projection, U the diagonal | 1 + 1 − 1 = 1 = leak(p(U), U) | holds | none |
| 3.11(c), Check | P(x) = diag([x ≥ 1], [x ≥ 2], [x ≥ 3]) | slice(1, 2) = diag(0, 1, 0); range = span(e₂, e₃) ∩ span(e₁, e₂); rank 2 − 1 | holds | none |
| 3.11(d) | e_x in ℝ³ at 0 ≤ 1 ≤ 3; b < a | (1, 0, 0)·(0, 1, 1) = 0, sum 1; e_b = e_a e_b = 0 forces 1 = 0 | holds | none |
| 3.12 | g > G; slot ((1, 2), 1), k = 1 | tiny at G in R_G means 0, so ⊆ₐ is ≤; dim X = res(0.6931) | holds | none |
| 3.13(c) | g ∘ f = id; f = 0 | w(U) = w(g f U) ≤ w(f U) ≤ w(U); dim 0 = 0 < dim U | holds; retraction needed | none |
| 3.13 Check | a wire with least zone only | "the zone ⊤" has no referent | imprecise | C01 |
| 4.14(b) | supplier's last Ruzsa form at (k, x) | ent k + ent map(x, f) ≤ ent(k + x) + ent map(k, f) | as cited | none |
| 4.14(c) last | second Ruzsa form at (flip x, z, m·y) | 2ent(z + my) ≤ 2ent(x + my) − 2ent x + 2ent(z + flip x) | equivalent to the claim | none |
| 4.14(d) | summed the route | d·ent map(x, f) − rank_x ≤ d·ent map(y, f) − rank_y + d(2ent(x + y) − ent x − ent y); second: 2[ent(x + 2my) + δ] − ent x − ent y | constants agree with the library's gap_grade | none |
| 4.14 Checks | point decks; m = 0 | all terms 0; gap₀ = ent x − ent y = −0.693 for the fresh deck on two points | holds under the laws | none |
| 4.15(c) | library b_grade | b (m + m) (S + r.mass) x + 2 * S * x.defect | same statement | none |
| 5.17 Checks | labels ∅, ρ = id; D = 0 | dim pull = dim(U ⊓ V) = dim U − leak(U, V); free bar of length 0 has dim 0 | holds | none |
| 5.19(b) | grading with rebate on U × V along f∘fst + snd | D(leak(fU, V) + dim V) − (leak(f red U, red V) + D dim V) | the stated term; library ht_whereIn | none |
| 5.19(c) | ht U = ht V = 0 | dim where(red U, f, red V) = D dim U − D leak(fU, V) = dim red(where); join: D(leak + dim V) on both sides | holds | none |
| 5.19(d) | dim² on two lines of a plane; dim | 0 + 4 > 1 + 1 with the product axiom failing; 0 + 2 = 1 + 1 | product axiom needed | none |
| Planned §3.68 (iii) | B = 2, s = 1; general s | (ℤ/p)^a ⊕ (ℤ/p²)^b with a + 2b = 2m, b ≥ m forces a = 0; (B − 1)sm − (s − 1)Bm = (B − s)m | holds | none |
| Planned §3.68 (i), (iv) | ℤ/p ⊕ ℤ/p³; Baer on S = R/π^B | d = 0, 2, 3, 4, 4; a map π^jS → S lands in ann(π^(B − j)) = π^jS | holds | none |

**The planned additions, as statements.** ClassicalArithmeticCompletion is on main; its Layer 3 ("polynomial and matrix arithmetic") ends at §3.67 and no heading or sentence of that README uses 3.68; §3.4 (uniqueness of invariant factors) and §3.41 (the structure theorem in invariant-factor form) are there; the statement is for every principal ideal domain and prime element; nothing on main or in an open roadmap states torsion lengths or modules of type (B^m) (searched by object); the README lists it under its supplier as a section the package adds. The entries for 1.20 and 1.21 have this roadmap as supplier, and each is a section of its own that says where it belongs; no roadmap states the row-sum size or the comparison of coordinates with conjugates (searched by object), and Mathlib has only what 1.21 says it has.

**Library declarations opened at the pin.** Mathlib: `NumberField.house`, `NumberField.house_mul_le`, `NumberField.house.basis_repr_norm_le_const_mul_house` (NumberTheory/NumberField/House.lean), `NumberField.basisMatrix`, `NumberField.inverse_basisMatrix_mulVec_eq_repr` (NumberTheory/NumberField/EquivReindex.lean), `NumberField.Embeddings.card`, `Matrix.linfty_opNorm_def`, `Matrix.linfty_opNNNorm_mul`, `Matrix.linfty_opNorm_mulVec` (Analysis/Matrix/Normed.lean), `IsLocalization.exist_integer_multiples_of_finite`, `Real.sInf_of_not_bddBelow`, `round`, `abs_sub_round`, `round_eq_zero_iff`, `round_two_inv`, `round_neg_two_inv` (Algebra/Order/Round.lean), `Algebra.discr_not_zero_of_basis`, `Algebra.discr_eq_det_embeddingsMatrixReindex_pow_two`, `Algebra.leftMulMatrix`, `Algebra.leftMulMatrix_eq_repr_mul`, `Algebra.leftMulMatrix_injective` (LinearAlgebra/Matrix/ToLin.lean), `Real.log_le_sub_one_of_pos`, `Real.one_sub_inv_le_log_of_pos`, `Real.log_le_self`, `Real.log_two_gt_d9`, `IsIdempotentElem.one_sub`, `CompleteOrthogonalIdempotents`, `GaloisConnection`, `Submodule.gc_map_comap`, `Module.length`, `Module.Baer.injective`, `Module.free_of_flat_of_isLocalRing`. Tau Ceti: `TauCeti.house`, `TauCeti.house_eq_numberField_house` (NumberTheory/Height/House.lean), `Matrix.mulHeight` (NumberTheory/Height/Matrix.lean). All exist under the names the README gives.

**Cross-roadmap citations resolved now.** PressureLawsAndTaggedPackets (open head): Conventions (har_σ = Re σ + Im σ), §1.7 (flows, contexts, Dom, requests, rebates), §1.8 (the laws, with the bound of the cost of an exact read at depth d by d·ent(f)), §1.10 (its title is "Batches and excess"; its bullet states that the Hartley coordinates identify K ⊗ ℝ with ℝ^(Arch K) and the sum-of-squares identity that 1.4 uses). PressureLawsAndTaggedPacketsPartV §1.1 and §1.2(a)–(f), each clause used in 4.14 read. SimultaneousArithmeticRealizationPartII §1.1(a)–(e) and §1.2(d). PressureLawsAndTaggedPacketsPartIII §§3.7 and 3.8. On main: ClassicalArithmeticCompletion §§3.4 and 3.41; UnboundedOperators §1.5; GraphConnectivityAndFlows §4.1; SlopesOfHermitianVectorBundles §§1.4 and 1.5; ArithmeticStatisticsPartIV §3.3. Against the filed texts of the family's three suppliers (no roadmap text exists): Part II on orders of magnitude (x ≺ y gives |x| < |y|), scales (G < G′ exactly when 1 ≺_v(G) v(G′); moderate passes to larger scales), the residue field (distinct elements differ by a non-tiny amount), maxima of legal maps on intervals, light sets and residue sums (f(i) ≤ Σf for f ≥ 0); Part III on zones, the weight axioms and w(U × V) = w(U) + w(V), and the dimension of a subobject.

**Sources, the seeded sample.** Read in full against the README: RC/Square/RowHt.lean, RowPrice.lean, Kit.lean, Station.lean (1.1, 1.2, 1.4, 1.7); and by every definition and theorem statement: RC/Glaze/Guard.lean, Trim.lean (1.3), RC/Square/Stamp.lean, RC/Lens/Cell.lean (1.6), RC/Square/Roof.lean (1.7), RC/HX/Bar.lean, BarDepth.lean, BarExact.lean (2.9, 2.10), RC/Lens/Projector.lean, Radial.lean, Eye.lean, Split.lean, Sized.lean (3.11, 3.12), ER/HX/Lucid.lean, ZoneImage.lean (3.13), RC/Flow/Rebate.lean, Height.lean, Marginal.lean (4.14–4.16), ER/QBar/Base.lean, Rebate.lean, Flat.lean (5.17, 5.19), RC/Place/Calibrate.lean and Frame.lean (the remark on Calibrates). Every declaration named on the Locators lines of the sampled sections is in the file named, and each clause of the sampled statements has its declaration with the same hypotheses (for instance the three one-time criteria of 2.9(d) are free_of_lower, free_of_one and free_of_ker, with ρ_B(U) = 0 and dim U = Bm in each). Sections 1.20 and 1.21 carry no source locator: they rest on Mathlib, opened above. Manuscripts at the page: OAI26TSF §7.5.5 and Definition 7.52 (p. 160), §10.2.1 (p. 277), Definition 10.13 (p. 279), Definitions 10.19 (p. 282) and 10.20 (p. 283), §16.1 (p. 436), 16.1.2 and Definition 16.2 (p. 437), Definition 16.3 (p. 438); OAI26BSD §3.4.1 and Definitions 3.28–3.29 (pp. 50–51), Definition 3.30 (p. 51); Con25PID Theorem 5.7 and its proof (p. 16), Example 5.32 (p. 23). Each comparison the README draws says what the page says (K standard and a prime menu containing 2 in OAI26TSF; the band cap in [.54, .58]; nt integral; the cost with the factor 1/n over integral matrices; separation with rebate). No locator was flagged by the author as unverified.

**Completeness and organisation.** Every section has a statement with its hypotheses, a route, a `*Needs:*` line, a status and, the two classical halves aside, a Locators line; every layer ends with Examples and Dependencies; the Checks are true and each excludes a named wrong variant (C01 aside). The five layers are the ones the filed text fixes; Layers 2 and 4 depend on nothing in Layer 1, Layer 3 needs 1.6, Layer 5 needs Layer 2, and the manuscript treats these subjects in the opposite order (§7.5.5, §10.2.1, §16.1), so no source's arrangement is followed.

Downstream use: the kernel inequality 4.15(c), 9 clauses: good flow → SimultaneousArithmeticRealizationPartII §1.1(d); request, mass → PressureLawsAndTaggedPackets §1.7 and 4.14(a); full deck and δ → PressureLawsAndTaggedPacketsPartV §1.2(a), (f); kernel, charge, gap → 4.14(a); quotes and b → 4.15(a); budgets → SimultaneousArithmeticRealizationPartII §1.1(a); blocks → its §1.2(d); map → PressureLawsAndTaggedPacketsPartV §1.1; existence of a kernel → 4.14(e).

Downstream use: the definition of a gauge 5.17(b), 8 clauses: scale and R_G → HyperfiniteLengthCategoriesPartII §§1.2, 2.6 (no roadmap text yet); length categories, zones, ker, image, dim, leakage → HyperfiniteLengthCategoriesPartIII §§2.4, 2.6–2.8 (the same); rolling action → 2.8(a); free bar → 2.9; a zone as an object → HyperfiniteLengthCategoriesPartIII §3.14(a) (the same); light labels and the residue sum → HyperfiniteLengthCategoriesPartII §4.12 (the same); weight → HyperfiniteLengthCategoriesPartIII §4.17 (the same); reduction data → 5.17(a).

Downstream use: the one-time criterion for free bars 2.9(d), 4 clauses: ρ_t on subobjects → 2.8(b); dim → HyperfiniteLengthCategoriesPartIII §3.9 (no roadmap text yet); concavity → 2.9(b), through HyperfiniteLengthCategoriesPartII §3.9(c) (the same); Free → 2.9.

Overlap check: read SimultaneousArithmeticRealizationPartII, SimultaneousArithmeticRealizationPartIV, PressureLawsAndTaggedPacketsPartIV, PressureLawsAndTaggedPacketsPartV, ActivationOfProjectedProducts; nothing shared (their kits, stations, rolls, quotes, gaps and kernels are other objects, N01; no roadmap on main is close; no open pull request changes this roadmap or drops an id it cites).

Source independence: 13 passages compared with 4 sources, one close paraphrase (C02), none copied; largest share OAI26lib, named on the Locators line of 19 of the 21 sections (the two manuscripts on 12); contents compared with the library's folders (RankCircuits Square, Glaze, HX, Lens, Flow; EllipticRank HX, QBar) and with the manuscript's order: independent.

Research link: the vocabulary of the restriction spaces of OpenAI (2026), *Finiteness of Tate–Shafarevich groups* §16.1, which OpenAI (2026), *On the Birch and Swinnerton-Dyer Conjecture* §3.4.1 extends to internal number fields; their formal assemblies use the family's headline; from the README's Summary, OAI26TSF §§7.5.5, 10.2.1, 16.1 and OAI26BSD §3.4.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the published-mathematics test fails (two unrefereed OpenAI preprints and their library) and is met for what the OpenAI library carries, verified file by file; field: number theory and lattice theory; no cited author matches the pull request's; the three classical additions rest on Mathlib and Conrad's notes.

Filed text: 19 sections and the three additions compared; departures: none (4.14(c) and (d) are carried as corrected: F03; the two additions filed for the roadmap on linear forms in logarithms are stated here in 1.20 and 1.21, that roadmap being one that may not be cited as a supplier; the third is placed at the end of its layer; the filed citations of the conventions of PressureLawsAndTaggedPackets are carried in the Standing notation).

## Not verifiable

- HyperfiniteLengthCategories and its Parts II and III as roadmaps: no roadmap text exists, so the 62 citations of their sections were compared with the filed texts of those roadmaps on the board (the clauses listed above), not with sections a reader can open; Part I §§2.4, 2.5, 3.6 and 3.7 I compared by subject only.
- Whether the tools of the content repository keep the supplier edges of the citations written without the section sign: the dependency check reports no problem, but it knows no roadmap of those names, so the edges cannot be seen until the three exist.
- Elaboration: not available in this lane.
- Automatic checks set aside as false positives: the lead that ClassicalArithmeticCompletion has no §3.68 (it is the planned addition); the three leads on the family's suppliers are true and are F01 of the first round.

## Source issues

- none

## For the human reviewers

- **Order of acceptance.** HyperfiniteLengthCategories and its Parts II and III are filed targets with triage only; this design cites 62 of their sections, written without the section sign (README, Conventions, "The family's suppliers"). The first round's finding on it was answered as not actionable in the package.
- **A roadmap that may not be cited.** The filed text asks the roadmap on linear forms in logarithms (on main) for two additions; the design states both itself (1.20, 1.21) and names that roadmap only by description.
- **Licence.** The sources are the openai/math repository (Apache-2.0 by its LICENSE file; machine-written, unrefereed); the README restates the library's definitions under the library's names in plain type.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "0f1cd90f094e87c1df886ff0f8a7b55557d5acef", "job": "REV-DESIGN-RestrictionSpacesOfStations~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x68"} -->
