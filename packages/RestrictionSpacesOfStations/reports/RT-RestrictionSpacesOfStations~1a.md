<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45706#issuecomment-8078694773 -->
Red team round 1 pass a (claude) of ad1d2bc

Verdict: needs_changes

**Source independence:** 12 passages compared with 4 sources (the comparison sentences of 1.1, 1.4, 1.6, 1.7, 2.8, 2.9, 4.15, 5.17 and 5.19, the classical half of 2.9, the source paragraph of the unit, the docstrings of `Suggested.lean` against RC/Square/Station.lean), none shared beyond formulas; largest share OAI26lib, 21 of 49 source citations; contents compared with OAI26lib only through the folder and file names the README gives (one file readable): each section restates one to three files, drawn from seven folders and not in folder order; order within layers forced by the `*Needs:*` lines.

**Research link:** The README's Summary places this vocabulary under the collection's formal assemblies for elliptic curves over ℚ (zeros of the completed L-function, rank against order of vanishing) and for finiteness of Tate–Shafarevich groups (OpenAI, 2026, OAI26BSD §3.4.1 and OAI26TSF §16.1); it rests on the README and on those two locators, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection, whose library and two unrefereed 2026 preprints carry every headline here (one library file read). Field: mathematics (number fields, modular lattices with dimension). No cited author matches the pull request's author.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The citations of the three HyperfiniteLengthCategories roadmaps on the `*Needs:*` lines carry no section sign, and in that form they are not read as citations at all

   A reader of the section check's result ("0 findings") concludes that every supplier section named on a `*Needs:*` line was resolved; for 12 of the 21 lines that is not so. The lines of 1.5–1.7, 2.8–2.10, 3.11–3.13 and 5.17–5.19 write `HyperfiniteLengthCategoriesPartIII 3.12`, `HyperfiniteLengthCategoriesPartII 1.2`, `HyperfiniteLengthCategories 2.4` and so on (126 such tokens in the README, on the `*Needs:*` lines and in the five Dependencies paragraphs), and the Conventions paragraph "The family's suppliers" (line 31) announces the form: "written without the section sign". I tested what the form does: on a copy of the README in which the only change is a `§` before each of these ids, the same section check reports 62 lines `UNRESOLVED: … HyperfiniteLengthCategoriesPartIII §2.8: no roadmap has that name` (and likewise for the other two roadmaps), where the README as it stands reports none. So the unsigned ids are dropped, not resolved: the supplier edges of Layers 1, 2, 3 and 5 to these three roadmaps are invisible to the tool that builds the order from these lines, and several of the ids coincide with sections of this roadmap (1.1, 1.2, 3.12, 3.13 exist here and in the suppliers), which is the case in which a later reading attributes them to the wrong roadmap. The cause is visible: the three roadmaps exist only as accepted designs on the board, with no folder on main and no open pull request, so a signed citation of them cannot resolve today.

   The smallest repair is the exact citation with the roadmap's full name and a sign on every `*Needs:*` line and in every Dependencies paragraph (`HyperfiniteLengthCategoriesPartIII §§3.9, 3.12 and 3.13`; `HyperfiniteLengthCategoriesPartII §1.2`), and the removal of the sentence of line 31 that announces the unsigned form. The citations then show what is true, that these sections cannot be resolved until the three suppliers have a pull request; that this holds the package behind them is the state of the merge order, not a defect of the text (see the last section). The mathematics is not affected: I read each cited section in the accepted designs by hand, and each exists and states what is used (table below).

**Summary.** One finding (P2), on the form of the supplier citations; three small corrections and one format note, none blocking. Every statement of the README, of `Suggested.lean` and of the unit added to ClassicalArithmeticCompletion was recomputed, and no mathematical statement was found false.

## C01 — The `*Needs:*` line of 2.9 cites the added supplier section by its layer and a description, where the rest of the README cites it as §3.68

Line 338 reads "ClassicalArithmeticCompletion Layer 3 (its section on torsion lengths and modules of type (B^m) over a principal ideal domain)", while the classical half of 2.9 (line 340), the Layer 2 Dependencies (line 395), the Locators of 2.10, the Scope and the contracts all write ClassicalArithmeticCompletion §3.68. One section is used, so one section is what the line should name; a reader of the line alone cannot tell which of the 68 units of that layer is meant. Write "ClassicalArithmeticCompletion §§3.4, 3.41 and 3.68" on the line when the unit is applied.

## C02 — Three `*Needs:*` lines omit something their own statement uses

The statement of 1.5 uses logHouse and rowHt of 1.1 directly (home(x) = ★logHouse(x), ht(A) = ★rowHt(A), line 160), and its line lists §§1.2 and 1.4 only. The statement of 1.6 opens "A stamp is a band (a, b)" (line 182), and the band is the one of the Conventions of PressureLawsAndTaggedPackets, as the Standing notation says; its line (199) names no section of that roadmap, where the filed text of §6 (board issue 41560) lists it among the needs. The same holds for Arch K in 1.1 (line 65; filed §1 lists the Conventions of PressureLawsAndTaggedPackets). No edge of the merge order changes, since 1.4 already cites that roadmap and 1.2 needs 1.1; add §1.1 to the line of 1.5 and the Conventions of PressureLawsAndTaggedPackets to the lines of 1.1 and 1.6, so that each line lists what its statement uses.

## C03 — `[Nonempty α]` is not needed by either of the two Lean statements on prices

`exists_clears_of_commonPrice_lt` and `commonPrice_mul_le` carry `[Finite α] [Nonempty α]`. For α empty the set whose infimum is taken is all of ℝ, so `commonPrice` is 0 by `Real.sInf_of_not_bddBelow`; the first conclusion `∃ b, ∀ a, …` holds with b = 1 vacuously, and the second reads 0 ≤ 0 + 0. `[Finite α]` is needed (α = ℕ, A_n = (1/n) over ℚ: no common denominator, the set is empty, sInf ∅ = 0 < 1, and no b exists). The hypothesis is the README's "α finite and nonempty" of 1.2(c), so the two files agree; if it is kept for that reason, a clause in 1.2(c) saying which of its statements need nonemptiness (commonPrice ≥ 0 does not either; "the set is bounded below" does) would tell an implementer what the hypothesis is for.

## N01 — One library name for one fact

The docstring of `rowSumSize` cites Mathlib `Matrix.linfty_opNNNorm_def`, and 1.20 with the Mathlib contract cites `Matrix.linfty_opNorm_def` for the same sentence. Both exist at the pin (Mathlib/Analysis/Matrix/Normed.lean); name the same one in both places, or both in the contract.

## Questions for the author

- 4.14(c) keeps the parenthesis that the comparison gap_m(x, y) ≤ gap_m(x, z) "needs no flow law", inside a clause that opens "Under the flow laws" and after 4.14(a), which says that ent is defined in PressureLawsAndTaggedPacketsPartV §1.2 for a flow satisfying the flow laws (that section opens "Let F satisfy the flow laws" and proves independence of the representative from them). Is the parenthesis meant as a remark on the proof only? As a statement for an arbitrary flow it has no defined ent to speak of. I could not settle it, because SimultaneousArithmeticRealizationPartII §1.1(b) does state its first group of laws of the preorder before the words "Under the flow laws".

## Declarations of Suggested.lean

No `variable`, `include` or `section` block: every binder is in the signature. Elaborated types as recorded for the nine declarations at this head; I ran no Lean.

| declaration | context (all binders explicit) | README | values on each side | result |
| --- | --- | --- | --- | --- |
| `rowSumSize` (def, real body) | K number field; m, n `Fintype`; value in `NNReal` | 1.20 | (1, i) over ℚ(i): max over the two embeddings of 1 + 1 = 2; its transpose: max(1, 1) = 1; m empty: `Finset.sup` over an empty product = 0 | agrees with 1.20 and both its Checks |
| `logHouse` (def) | K number field | 1.1 | 1/2 ↦ log max(1, 1/2) = 0; 3 ↦ log 3 ≈ 1.0986; 0 ↦ 0 | agrees with the witness of the Conventions |
| `rowHt` (def) | as `rowSumSize` | 1.1 | (1, i): log 2 ≈ 0.6931; no rows: log max(1, 0) = 0 | agrees |
| `Clears` (def) | b : K, A, r : ℝ | 1.2 | b = 0 excluded by the first conjunct; b = 2, A = (1/2) over ℚ, r = log 2: 2 ≠ 0, integral, 2·(1/2) = 1 integral, logHouse 2 = log 2 ≤ r, rowHt((1)) = 0 ≤ r | agrees; the wrong model without b ≠ 0 gives price 0 everywhere, excluded |
| `commonPrice` (def) | α arbitrary type, one shape m × n | 1.2 | α = Unit, A = (1/2): set [log 2, ∞), value log 2; α empty: set ℝ, value 0 | agrees with the Check "The empty family" |
| `rowHt_mul_le` | l, m, n `Fintype` | 1.1(b) | A = (1, i), B = (1, 1)ᵀ over ℚ(i): AB = (1 + i), log max(1, √2) ≈ 0.3466 ≤ 0.6931 + 0; m empty: AB = 0, 0 ≤ sum of two nonnegative terms; x = 2, A = (1): equality log 2 | true; not a one-lemma consequence (needs `Matrix.linfty_opNNNorm_mul` at each embedding, the maximum over embeddings and log⁺(uv) ≤ log⁺u + log⁺v) |
| `rowHt_add_le` | m, n `Fintype` | 1.1(b) | A = B = (1) over ℚ: log 2 ≈ 0.6931 ≤ 0 + 1, and > 0 = max, so a constant is needed; A = −B: 0 ≤ 1 | true |
| `exists_clears_of_commonPrice_lt` | `[Finite α] [Nonempty α]` | 1.2(c) | α = Unit, A = (1/2), r = 0.7: b = 2; α = ℕ, A_n = (1/n): set empty, hypothesis 0 < r holds, no b, so `Finite` is needed; α empty: holds vacuously | true; C03 |
| `commonPrice_mul_le` | `[Finite α] [Nonempty α]`, shapes l × m and m × n | 1.2(c) | A = B = (1/2) over ℚ: log 4 ≈ 1.3863 ≤ 0.6931 + 0.6931, equality | true; C03 |

Headline theorems of the README (Summary, lines 9–12): sizes and prices (1.1(b), 1.2(c)), stated; free bars (2.9(b), (d)), heights of decks (4.14(e), 4.15(c)), grading on pairs (5.19(b), (d)), each named in the module docstring as not statable with the carrier it lacks. I confirmed that no file of the pinned Mathlib or Tau Ceti defines a length category at a scale, a residue field of a scale, a flow, a deck or a weight in these senses (the three roadmaps that define the first two have no folder anywhere in the content repository, and the other carriers are in open pull requests only), so none of the three is statable and none is forced through a stand-in. Padding: none of the four theorems follows by one tactic or one library lemma; the five definitions are each used by a stated theorem.

## The adversarial pass

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a), iff for rowHt ≤ r | r < 0; no rows | rowHt ≥ 0 so false on both sides for r < 0; no rows: N = 0, rowHt = 0 ≤ r iff r ≥ 0, and the row condition is empty | holds both ways | none |
| 1.1(b), sum law | A = B = (1) | log 2 against max(0, 0) + log 2 from 1.20, ≤ 0 + 1 since log 2 ≈ 0.693 | holds, constant needed | none |
| 1.2(b), ab clears A + B at r + s + 1 | a = b = 2, A = B = (1/2), r = s = log 2 | (ab)(A + B) = (4): rowHt = log 4 ≈ 1.386 ≤ 2 log 2 + 1; route: b(aA) + a(bB) = (2) + (2), max(log 2 + log 2, log 2 + log 2) + 1 | holds | none |
| 1.2, Checks | (1/2), (1/4) over ℚ | prices log 2 and log 4 (4 must divide b); product law log 4 = log 2 + log 2 | Checks true and sharp | none |
| 1.3(a), weight(ab) ≤ weight(a)weight(b) | zero divisors: ab = 0 with a, b ≠ 0; ‖a‖ = ‖b‖ = 1/2 | 0 ≤ 1·1; max(1, 1/4) = 1 ≤ 1·1 | holds | none |
| 1.3(c), rounding identities | d = 1, A = B = (1/2); the product identity expanded | ⌊1⌉ − ⌊1/2⌉ − ⌊1/2⌉ = 1 − 1 − 1 = −1, weight 1 ≤ e²; (a − e_A)(b − e_B) − (ab − d·e_AB) = d·e_AB − (e_A·β + a·e_B) with a = dA, β = ⌊dB⌉, as written; guards max(u + log d + v + 1, log d + u + v) + 1 = log d + u + v + 2, then + 1 | holds | none |
| 1.3, negative guards | u = −1, one entry 1/10 | weight = 1 > e^(−1): not guarded, so only 0 is | Check true | none |
| 1.4(a) | ℚ(i), b = (1, i) | H = [[1, 1], [1, −1]], H′ = H/2, H′H = 1; x = 1 + i: c = (1, 1), Hc = (2, 0) = (har_id x, har_conj x); \|σ(x)\|² = (2² + 0²)/2 = 2 | holds; the constant 2 of the last bound covers har = 2 > √2 | none |
| 1.4, scaleCost and the bound of Calibrates | ℚ, ℚ(i); s = scaleCost ≥ 2 | 2; 2 + log 2 + (log 4)/2 ≈ 3.386; 11s² ≤ s⁶ needs s⁴ ≥ 11, and 2⁴ = 16 | holds | none |
| 1.5(b) | p = 2 | log 2 ≈ 0.693 ∈ [1/2, 2] | holds, extreme case | none |
| 1.6(b), (c) | a = 1, b = 2, t = 1; cell (l, r) = (1, 3/2) | ℓ = μ = 0.6931, ν = 0.5, μ/b = 0.3466 ≤ 0.5 ≤ 0.6931 = μ/a; self = 0.5·log(2.885) ≈ 0.5298 ∈ [0.25, 2]; μ_s = log 1.5 ≈ 0.4055, ν_s = 1/3: l·ν_s = 0.333 ≤ 0.4055 ≤ r·ν_s = 0.5; t(r − l) = 0.5 ≤ r·μ_s = 0.608; l·μ_s = 0.4055 ≤ 0.5; clip: μ_s(0, 3) = log 2 − log 1 | holds; the reversed sign of ν_s would give −1/3 and break l·ν_s ≤ μ_s | none |
| 1.7(c), u < r | r ≤ u | bar moderate at r, hence at u (moderate passes to larger scales), against 1 ≺_v(u) bar | contradiction as stated; matches the library's Settings.gaps, read in OAI26lib | none |
| 1.20 | (1, i) and its transpose; identity on ∅ | 2 and 1; N(1) = 0 on ∅ | Checks true | none |
| 1.21 | ℚ(i), ω = (1, i) | Ω = [[1, i], [1, −i]], Ω⁻¹ = [[1/2, 1/2], [−i/2, i/2]] (product checked entrywise = 1), norms 2 and 1; R(i) = [[0, −1], [1, 0]], entries ≤ 1·2·1 | holds | none |
| 2.8(c), (d) | ℤ/p³, ρ_1 = p; f additive | Ker_1 of length 1, Im_1 of length 2, sum 3; f(U ∩ f⁻¹V) = f(U) ∩ V and f⁻¹(U + f(V)) = f⁻¹(U) + V elementwise; dim f⁻¹U = dim ker + dim(Im ∩ U) = dim X − leak(Im, U) | holds | none |
| 2.8, wrong model | shift (x, y) ↦ (0, x) on k² | additive, nilpotent, but k·(1, 0) is not stable | excluded by the stability axiom | none |
| 2.9(a) | t ≤ 0; t ≥ B; (ℤ/p³)² | U ⊓ Ker_t: 0 = ρ_(B−t)(U) (dimension (B − (B − t))⁺m = 0); U = ρ_(B−t)(U) since B − t ≤ 0; depth(1) = 2 = min(1, 3)·2 | holds for all t | none |
| 2.9(b), concavity | ℤ/p ⊕ ℤ/p³; the minimum argument | depth 0, 2, 3, 4, 4; φ(2y − a) + φ(a) ≤ 2φ(y) with φ(a) = 0 and φ(y) minimal gives φ(y) ≤ 2φ(y) | holds; the route does not use an Archimedean order | none |
| 2.9(c) | B ≤ 0; B ≤ s; ℚ_p/ℤ_p | ρ_B = id so U = 0; U ≤ ρ_s(U) ≤ ρ_B(U) = 0; pM = M ≠ 0 with no B | holds; hypothesis needed | none |
| 2.9(d), one time | ℤ/p ⊕ ℤ/p⁵, B = 3, m = 2, s = 1; algebra | ℓ = 6, ℓ(pM) = 4 ≥ 4 but p³M ≠ 0; (B − t)sm − (s − t)Bm = t(B − s)m | hypothesis ρ_B(U) = 0 needed; route sound | none |
| 2.10(c), all three | f : (ℤ/p²)² → ℤ/p² projection; f = p on ℤ/p² | (2, 2), kernel (2, 1), image (2, 1); second example: kernel of length 1 has dim ρ_1 = 0 ≠ (2 − 1)·(1/2), not free | holds; Checks true | none |
| 2.10(e), (f) | B = 0; r ≤ t | both conditions say dim ρ_t(U) = 0; ρ_r(U) ⊓ ker f = ρ_r(U) ⊓ ρ_t(U) = ρ_t(U), dim ρ_r(fU) = (B − r)m − (B − t)m | holds | none |
| 3.11(a), leak formula | k², p first projection, U = k·(1, 1) | 1 + 1 − 1 = 1 = leak(p(U), U) | holds | none |
| 3.11(c), (d) | k³ with thresholds 1, 2, 3; ties x_i = x_(i−1); max in place of min | slice(1, 2) = diag(0, 1, 0), rank 2 − 1; a tie gives the idempotent 0; max forces id = P(a)P(b) = 0 | holds; wrong convention excluded | none |
| 3.12(a) | g > G | tiny at G and in R_G forces 0, so the relation is ≤ | Check true | none |
| 3.12(b), closure under ⊓, ⊔, images, preimages | leak(PU ⊔ PV, U ⊔ V) ≤ leak(PU, U) + leak(PV, V); leak(Q f⁻¹U, f⁻¹U) = leak(P(U ⊓ range f), U) ≤ leak(PU, U) | each tiny | holds | none |
| 4.14(c), last inequality | reduction to the supplier's second form | ent x + ent(z + m·y) ≤ ent(x + m·y) + ent(z + flip x) is that form at (flip x, z, m·y) | holds given the supplier | none |
| 4.14(d), both | algebra | d·ent map(x, f) − rank_x ≤ d·ent map(y, f) − rank_y + d(2ent(x + y) − ent x − ent y); entropy form with y := x, b := 2m·y gives ent(x + x + 2my) ≤ ent(x + 2my) + δ(x) | holds given the supplier | none |
| 4.14, Checks | gap_0(point 0, y), ent y = log 2 | 2·0 − 0 − log 2 = −log 2 | Check true | none |
| 4.15(b), (c) | S = 0; x = k = point(a); concavity in S | b = 0; 0 ≤ 0; a(h + Sd) + a′(h + Td) = h + (aS + a′T)d | holds | none |
| 5.17, trivial gauge | labels = ∅, ρ_t = id, ht = dim, δ = 0, lip = 1 | pull(U, t, V) = U ⊓ V has dimension dim U − leak(U, V); grading is rank–nullity with an empty sum | a gauge | none |
| 5.18(b) | p ∉ labels; p ∈ labels | 0 ≤ 0; dim red U − dim red(U ⊓ V) = D·leak(U, V) | holds | none |
| 5.19(b), rebate term | f = id | D·leak(U, V) − leak(red U, red V) = dim(red U ⊓ red V) − dim red(U ⊓ V) | as the comparison says | none |
| 5.19(d) | w = dim; w = dim² on two lines of a plane | modular equality; 0 + 4 > 1 + 1, and dim² fails w(U × V) ≤ w(U) + w(V) (4 > 2) though it satisfies the grading | (d) uses the product axiom, as the Check says; the supplier's definition of a weight has exactly these three axioms | none |
| ClassicalArithmeticCompletion §3.68 (i)–(iv) | ℤ/p ⊕ ℤ/p³; (iii) at B = 5, s = 2, m = 1 and at s = 1; (iv) at B = 1, f = p on ℤ/p²; Baer step on ℤ/p³ | d = 0, 2, 3, 4, 4; (B − 1)sm − (s − 1)Bm = 8 − 5 = 3 = (B − s)m, and at s = 1 the bound d(1) ≤ m is the hypothesis itself; kernel and image of type (1¹), M of type (2), so π^B M = 0 is needed; g(p) ∈ ann(p²) = pS | holds | none |

Checks tested: 63 (the 56 Checks of 1.1–5.19 and the seven witnesses of the Conventions), all true; none is vacuous in the sense that the plausible wrong object also passes (each negative Check names the wrong model it excludes).

## Supplier citations of the `*Needs:*` lines

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.4 | PressureLawsAndTaggedPackets §1.10 | yes | yes | open head; the section is headed "Batches and excess" and its last items state the Hartley identification of K ⊗ ℝ with ℝ^(Arch K) |
| 1.5 | HyperfiniteLengthCategories 2.4 | yes | yes | accepted design on the board; heading and the clauses named in the contract read |
| 1.5 | HyperfiniteLengthCategories 2.5 | yes | yes | accepted design on the board; heading and the clauses named in the contract read |
| 1.5 | HyperfiniteLengthCategories 3.6 | yes | yes | accepted design on the board; heading and the clauses named in the contract read |
| 1.5 | HyperfiniteLengthCategories 3.7 | yes | yes | accepted design on the board; section read |
| 1.6 | HyperfiniteLengthCategories 2.4 | yes | yes | accepted design on the board; heading and the clauses named in the contract read |
| 1.6 | HyperfiniteLengthCategories 2.5 | yes | yes | accepted design on the board; heading and the clauses named in the contract read |
| 1.6 | HyperfiniteLengthCategories 3.6 | yes | yes | accepted design on the board; heading and the clauses named in the contract read |
| 1.6 | HyperfiniteLengthCategories 3.7 | yes | yes | accepted design on the board; section read |
| 1.6 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | accepted design on the board; section read |
| 1.7 | HyperfiniteLengthCategories 2.5 | yes | yes | accepted design on the board; heading and the clauses named in the contract read |
| 1.7 | HyperfiniteLengthCategories 3.6 | yes | yes | accepted design on the board; heading and the clauses named in the contract read |
| 1.7 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes | accepted design on the board; section read |
| 1.7 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | accepted design on the board; section read |
| 1.7 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | accepted design on the board; section read |
| 2.8 | HyperfiniteLengthCategoriesPartIII 2.4 | yes | yes | accepted design on the board; section read |
| 2.8 | HyperfiniteLengthCategoriesPartIII 2.6 | yes | yes | accepted design on the board; section read |
| 2.8 | HyperfiniteLengthCategoriesPartIII 2.7 | yes | yes | accepted design on the board; section read |
| 2.8 | HyperfiniteLengthCategoriesPartIII 2.8 | yes | yes | accepted design on the board; section read |
| 2.8 | HyperfiniteLengthCategoriesPartIII 3.9 | yes | yes | accepted design on the board; section read |
| 2.8 | HyperfiniteLengthCategoriesPartIII 3.10 | yes | yes | accepted design on the board; section read |
| 2.8 | HyperfiniteLengthCategoriesPartIII 3.12 | yes | yes | accepted design on the board; section read |
| 2.8 | HyperfiniteLengthCategoriesPartIII 3.14 | yes | yes | accepted design on the board; section read |
| 2.9 | HyperfiniteLengthCategoriesPartII 3.9 | yes | yes | accepted design on the board; section read |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.9 | yes | yes | accepted design on the board; section read |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.12 | yes | yes | accepted design on the board; section read |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.14 | yes | yes | accepted design on the board; section read |
| 2.9 | ClassicalArithmeticCompletion §3.4 | yes | yes | main; the count of π^(s−1)T/π^sT over R/(π) is in its proof paragraph |
| 2.9 | ClassicalArithmeticCompletion §3.41 | yes | yes | main; invariant-factor form for finitely generated modules |
| 2.9 | ClassicalArithmeticCompletion Layer 3 (the section on torsion lengths and type (B^m)) | yes, as the unit the package adds (id 3.68, free on main) | yes | cited by layer and description on this line, by §3.68 elsewhere: C01 |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.12 | yes | yes | accepted design on the board; section read |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.13 | yes | yes | accepted design on the board; section read |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.14 | yes | yes | accepted design on the board; section read |
| 3.11 | HyperfiniteLengthCategoriesPartIII 3.9 | yes | yes | accepted design on the board; section read |
| 3.11 | HyperfiniteLengthCategoriesPartIII 3.12 | yes | yes | accepted design on the board; section read |
| 3.11 | HyperfiniteLengthCategoriesPartIII 3.13 | yes | yes | accepted design on the board; section read |
| 3.12 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes | accepted design on the board; section read |
| 3.12 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | accepted design on the board; section read |
| 3.12 | HyperfiniteLengthCategoriesPartII 2.6 | yes | yes | accepted design on the board; section read |
| 3.12 | HyperfiniteLengthCategoriesPartIII 1.1 | yes | yes | accepted design on the board; section read |
| 3.12 | HyperfiniteLengthCategoriesPartIII 2.8 | yes | yes | accepted design on the board; section read |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.10 | yes | yes | accepted design on the board; section read |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.12 | yes | yes | accepted design on the board; section read |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.14 | yes | yes | accepted design on the board; section read |
| 3.13 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | accepted design on the board; section read |
| 3.13 | HyperfiniteLengthCategoriesPartIII 2.6 | yes | yes | accepted design on the board; section read |
| 3.13 | HyperfiniteLengthCategoriesPartIII 2.7 | yes | yes | accepted design on the board; section read |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.9 | yes | yes | accepted design on the board; section read |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.10 | yes | yes | accepted design on the board; section read |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.12 | yes | yes | accepted design on the board; section read |
| 3.13 | HyperfiniteLengthCategoriesPartIII 4.15 | yes | yes | accepted design on the board; section read |
| 3.13 | HyperfiniteLengthCategoriesPartIII 4.17 | yes | yes | accepted design on the board; section read |
| 4.14 | PressureLawsAndTaggedPackets §1.7 | yes | yes | open head; section read |
| 4.14 | PressureLawsAndTaggedPackets §1.8 | yes | yes | open head; section read |
| 4.14 | PressureLawsAndTaggedPacketsPartV §1.1 | yes | yes | open head; section read |
| 4.14 | PressureLawsAndTaggedPacketsPartV §1.2 | yes | yes | open head; section read |
| 4.14 | SimultaneousArithmeticRealizationPartII §1.1 | yes | yes | open head; section read |
| 4.14 | SimultaneousArithmeticRealizationPartII §1.2 | yes | yes | open head; section read |
| 4.15 | SimultaneousArithmeticRealizationPartII §1.1 | yes | yes | open head; section read |
| 4.15 | SimultaneousArithmeticRealizationPartII §1.2 | yes | yes | open head; section read |
| 4.16 | PressureLawsAndTaggedPackets §1.7 | yes | yes | open head; section read |
| 4.16 | PressureLawsAndTaggedPacketsPartV §1.1 | yes | yes | open head; section read |
| 4.16 | SimultaneousArithmeticRealizationPartII §1.1 | yes | yes | open head; section read |
| 5.17 | HyperfiniteLengthCategoriesPartII 2.6 | yes | yes | accepted design on the board; section read |
| 5.17 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | accepted design on the board; section read |
| 5.17 | HyperfiniteLengthCategoriesPartIII 2.4 | yes | yes | accepted design on the board; section read |
| 5.17 | HyperfiniteLengthCategoriesPartIII 3.14 | yes | yes | accepted design on the board; section read |
| 5.17 | HyperfiniteLengthCategoriesPartIII 4.17 | yes | yes | accepted design on the board; section read |
| 5.18 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | accepted design on the board; section read |
| 5.18 | HyperfiniteLengthCategoriesPartIII 2.6 | yes | yes | accepted design on the board; section read |
| 5.18 | HyperfiniteLengthCategoriesPartIII 2.7 | yes | yes | accepted design on the board; section read |
| 5.18 | HyperfiniteLengthCategoriesPartIII 2.8 | yes | yes | accepted design on the board; section read |
| 5.18 | HyperfiniteLengthCategoriesPartIII 4.15 | yes | yes | accepted design on the board; section read |
| 5.18 | HyperfiniteLengthCategoriesPartIII 4.17 | yes | yes | accepted design on the board; section read |
| 5.19 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | accepted design on the board; section read |
| 5.19 | HyperfiniteLengthCategoriesPartIII 2.7 | yes | yes | accepted design on the board; section read |
| 5.19 | HyperfiniteLengthCategoriesPartIII 4.17 | yes | yes | accepted design on the board; section read |
Citations by section sign in running text (the routes, the Conventions and the contracts) were checked against the same sections and are not repeated here. The sections compared only (UnboundedOperators §1.5, GraphConnectivityAndFlows §4.1, SlopesOfHermitianVectorBundles §§1.4 and 1.5, on main) exist under those numbers with the subjects the README gives them.

## Dependency check

```
depcheck: 138 roadmaps, 683 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); SimultaneousArithmeticRealizationPartII (#8905 at 31ebd7a)
sections: 0 finding(s) against 1f4bb6cb21a8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

This result does not cover the citations of R01: with the sign restored on a copy of the README, the same check reports 62 UNRESOLVED lines, all for the three HyperfiniteLengthCategories roadmaps.

## Verified sound

- Declarations read: 9 of 9 in `Suggested.lean` (5 definitions with real bodies, 4 theorems with `sorry`); no `set_option`, no `lemma`, no sorry'd data, no section variables; names and generality equal to the README's (1.1, 1.2, 1.20).
- Targets read: all 21 sections of the README (1.1–1.7, 1.20, 1.21, 2.8–2.10, 3.11–3.13, 4.14–4.16, 5.17–5.19), every clause and every route, and the unit `additions/torsion-lengths-type-bm.md`; the pass above records the instances. No false statement found.
- Checks tested: 63 (56 Checks, 7 witnesses), all true.
- Locators verified: 22. OAI26TSF: §7.5.5 and Definition 7.52 (p. 160), §10.2.1 (p. 277), Definition 10.13 and the two height requirements after it (p. 279), Definitions 10.19 (p. 282) and 10.20 (p. 283), §16.1 (p. 436), 16.1.2 and Definitions 16.1–16.2 (p. 437), Definition 16.3 (p. 438), Definitions 16.4 and Example 16.7 (p. 439), Definition 16.11 (p. 442), Definition 16.14 (p. 447); printed page numbers read from the running heads. OAI26BSD: §3.4.1, Definitions 3.28–3.29 (pp. 50–51), 3.30 (p. 51), 3.31–3.33 (p. 52), 3.81 (p. 104). Con25PID: Theorem 5.7 with its proof (p. 16), Example 5.32 (p. 23). OAI26lib: RC/Square/Station.lean, all 19 declaration names the README lists for it in 1.5 and 1.7, and the fields of Settings and Fits against 1.7(c)–(d). Each comparison sentence of the README says what the source says at its locator.
- Pinned declarations opened: 34 of the 38 Mathlib and Tau Ceti names of the README and of the unit, all present with the stated content (`round`, `GaloisConnection` and `Module.length` were seen only inside the statements opened, `Nat.ceil` not at all); `NumberField.house.basis_repr_norm_le_const_mul_house` is for Mathlib's chosen integral basis with a constant depending on K, as 1.21 says; `TauCeti.length_quotSMulTop_eq_length_torsionBy` states ℓ(M/rM) = ℓ(M[r]) for M of finite length.
- Sibling citations checked: 77 on the `*Needs:*` lines (table above), plus the clause-level citations of the routes; every cited section exists and states what is used.
- Supplier addition: ClassicalArithmeticCompletion on main ends its Layer 3 at §3.67, a `###` heading followed by the layer's Examples; no unit or sentence of that README uses the id 3.68; the unit has the form of §3.67 (statement, hypotheses, source paragraph, "To prove this", Checks, `*Needs:*` with links), carries no record line and no gap, cites Con25PID only at locators the two READMEs give, and derives (i)–(iv) from its §§3.4 and 3.41. It is general (any principal ideal domain and prime element). Nothing with this statement was found on main or at the open heads (the hits for "torsion lengths" are CohomologyComparisons §5.5 and RationalTwoTorsionTwoConverse, on other objects).
- Ownership: no `Suggested.lean` on main or at an open head declares `rowSumSize`, `rowHt` or `commonPrice`. The package changes only its folder (README, Lean file, `additions.json`, the unit, `metadata.toml`, its report).
- Policy: no pull-request number, process narrative or machine path in the README, the Lean file, `sources.toml` or the unit.
- Filed text: 26 sections compared (Scope, statuses, Owned elsewhere, Notation, §§1–19, the three additions of §§1, 4 and 9, Why it matters, Known sources); departures: none. The filed citations of LinearFormsInLogarithms §§3.2–3.3 are carried as the Mathlib citations of 1.1 and 1.2 and as the sections 1.20 and 1.21, which is where the plan of additions places them; 4.14(c)–(d) carry `corrected: F03`, checked against that finding (gap_m(x, 0) = ent x needs ent 0 = 0, a flow law).

## Not verifiable

- OAI26lib beyond RC/Square/Station.lean: of the library, only that file's text was available to this review. The declaration lists of the other 18 Locators lines, and with them the filed status "proved in the collection's Lean development" for those sections, were not opened. The status stays as filed.
- The three HyperfiniteLengthCategories roadmaps were read as accepted designs on the board; they may change before they reach a pull request.
- Elaboration: I ran no Lean. The binder comparison rests on the recorded elaborated signatures of the nine declarations.
- The two open revisions of ClassicalArithmeticCompletion were not re-read for the id 3.68; I know of no second adder of that id.

Source independence: 12 passages compared with 4 sources (the comparison sentences of 1.1, 1.4, 1.6, 1.7, 2.8, 2.9, 4.15, 5.17 and 5.19, the classical half of 2.9, the source paragraph of the unit, the docstrings of `Suggested.lean` against RC/Square/Station.lean), none shared beyond formulas; largest share OAI26lib, 21 of 49 source citations; contents compared with OAI26lib only through the folder and file names the README gives (one file readable): each section restates one to three files, drawn from seven folders and not in folder order; order within layers forced by the `*Needs:*` lines.
Research link: The README's Summary places this vocabulary under the collection's formal assemblies for elliptic curves over ℚ (zeros of the completed L-function, rank against order of vanishing) and for finiteness of Tate–Shafarevich groups (OpenAI, 2026, OAI26BSD §3.4.1 and OAI26TSF §16.1); it rests on the README and on those two locators, which I read.
Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection, whose library and two unrefereed 2026 preprints carry every headline here (one library file read). Field: mathematics (number fields, modular lattices with dimension). No cited author matches the pull request's author.

## Source issues

- none

## For the human reviewers

- **Suppliers not yet in the repository.** HyperfiniteLengthCategories and its Parts II and III exist only as accepted designs on the board; Layers 1, 2, 3 and 5 rest on them, and a signed citation of them cannot resolve until they have a pull request (R01).
- **A filed supplier the board forbids.** The filed text (board issue 41560, §§1, 2, 4) places the row-sum size and the comparison of coordinates in LinearFormsInLogarithms §§3.2–3.3; the README states them as 1.20 and 1.21 and names that roadmap only as "the roadmap on linear forms in logarithms" (lines 247, 269, 691).
- **Licence and reuse.** Every section restates one to three files of the formal library of openai/math (Apache-2.0 per the filed text), and `rowHt`, `commonPrice` in `Suggested.lean` bear the library's names (RC/Square/RowHt.lean, RowPrice.lean, per the README's Locators); those files were not readable here.
- **Not tested.** OAI26lib has the largest share of the locators and only RC/Square/Station.lean of it could be read: wording and arrangement were not compared with its other files.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ad1d2bc75a8a974868c61401493e7cd7d93d7e1f", "job": "RT-RestrictionSpacesOfStations~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x67"} -->
