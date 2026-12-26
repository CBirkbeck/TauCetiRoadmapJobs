<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45706#issuecomment-8080826157 -->
Red team round 2 pass a (claude) of aa6fb40

Verdict: accepted

**Source independence:** 14 passages compared with 3 sources (the comparison sentences of 1.1, 1.4, 1.6, 1.7, 2.8, 2.9, 4.15, 5.17, 5.19 and the statement of 5.17(b) against OAI26TSF and OAI26BSD at their locators; the classical half of 2.9 and the source paragraph, statement and route of the unit against Con25PID), none shared beyond formulas and runs of at most five words of standard terms; largest share OAI26lib, 21 of 42 source citations; contents compared with OAI26lib only through the 33 file paths the README gives (one file readable): sections draw on one to three files each, Layer 1 on four folders and Layer 3 on two, not in folder order; the order of sections inside each layer is forced by their `*Needs:*` lines.

**Research link:** The Summary places this vocabulary under one step of the machine-written formal proofs (OpenAI, 2026) on zeros of elliptic L-functions, rank against order of vanishing, and finiteness of Tate–Shafarevich groups; its notions restate OAI26TSF §§7.5.5, 10.2.1, 16.1 and OAI26BSD §3.4.1. Rests on the README and on those passages, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics, and importance and fit for the OpenAI mathematics collection, whose library and two unrefereed 2026 preprints carry every headline. Field: mathematics (number fields, modular lattices with dimension). No cited author matches the pull request's author. 1.20, 1.21 and §3.68 are textbook facts.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; one small correction and three format notes, none blocking. The one finding of round 1 that asked for a change of the mathematics (the classical half of 2.9) is repaired and the repair introduced no error; the finding on the form of the citations of the three HyperfiniteLengthCategories roadmaps was answered "not actionable in this package", and the reason given still holds at this head, so it is not raised again. Every section of the README, the nine declarations of `Suggested.lean` and the unit added to ClassicalArithmeticCompletion were recomputed; no statement was found false.

## The findings of round 1, one by one

**Pass a, F01 (P2), the citations of the three HyperfiniteLengthCategories roadmaps without a section sign: not repaired, settled as not actionable; the reason holds.** The lines are unchanged, for example the `*Needs:*` line of 3.11: "HyperfiniteLengthCategoriesPartIII 3.9; HyperfiniteLengthCategoriesPartIII 3.12; HyperfiniteLengthCategoriesPartIII 3.13". The reason given was that the three roadmaps have no folder on main and no open pull request, so a signed citation cannot resolve. I checked it at this head: the list of open roadmap pull requests has no roadmap of these names, main has no such folder, and the board has only an accepted design for each. Each id on these lines stands after its roadmap's full name, one id per item, which is not the list-after-one-opener form that loses ids. I do not re-raise it. It stays a fact for the human reviewers (last section).

**Pass b, F01 (P2), the classical half of 2.9 stated for every module of finite length: repaired.** The paragraph now reads "With ρ_t multiplication by π^t (t ∈ ℕ) on a finitely generated module M killed by a power of π, over a principal ideal domain R with prime π, and dim the length". On the witness of the finding, ℤ/p ⊕ ℤ/q, the module is now excluded (no power of p kills ℤ/q); on ℤ/p ⊕ ℤ/p³ the paragraph gives depth(1) = 2, the number of cyclic summands, and increments 2, 1, 1, 0, which are the numbers of summands of order at least p, p², p³, p⁴. The hypothesis is now the one of the unit §3.68 and of the contract under "From TauCetiRoadmap.ClassicalArithmeticCompletion". No new error.

**Pass a, C01 and pass b, C02, the `*Needs:*` line of 2.9 cites the added section by its layer and title: not changed, disputed; the reason holds.** The line still reads "ClassicalArithmeticCompletion Layer 3 (its section on torsion lengths and modules of type (B^m) over a principal ideal domain)". I repeated the control on a copy of the README with "ClassicalArithmeticCompletion §§3.4, 3.41 and 3.68" on that line: the section check then reports `UNRESOLVED: … ClassicalArithmeticCompletion §3.68: not in the README`, because the unit is applied to the supplier only when the roadmap is ported. The title on the line identifies one section, and §3.68 stands in the classical half, the Dependencies of Layer 2, the Locators of 2.10, the Scope and the contracts. Nothing further is asked.

**Pass a, C02, three `*Needs:*` lines omitted something their statement uses: repaired.** 1.1 now lists "PressureLawsAndTaggedPackets Conventions", 1.5 "§§1.1, 1.2 and 1.4", 1.6 "PressureLawsAndTaggedPackets Conventions", and the Dependencies paragraph of Layer 1 agrees with all three. The Conventions of that roadmap, at its open head, define Arch K ("Embeddings") and bands with 0 < a < b ("Bands"). The section check finds no cycle.

**Pass a, C03, `[Nonempty α]` is not needed by the two Lean statements on prices: repaired by a sentence.** 1.2(c) now says "Of these statements only the lower bound by 0 needs α nonempty: for α empty the set is all of ℝ, commonPrice(A) = 0, the condition on b is vacuous, and the termwise laws read 0 ≤ 1, 0 = 0 and 0 ≤ 0." Recomputed for α empty: every r qualifies (b = 1), the set is not bounded below, `sInf` gives 0; 0 ≤ 0 + 0 + 1, 0 = 0, 0 ≤ 0 + 0. True. The hypothesis stays in both files, as filed.

**Pass b, C01, the Nakayama Check of 2.9 used a module of infinite length: repaired.** The Check now uses M = ℤ/q over ℤ with ρ_t = p^t, q ≠ p: length 1, pM = M (p is a unit modulo q), so M ≤ ρ_s(M) for every s > 0, M ≠ 0, and p^B M = M ≠ 0 for every B. Its last sentence, depth_M(1) = ℓ(M/pM) = 0 with one cyclic summand, is true and agrees with the repaired classical half.

**Pass a, N01, two library names for one fact: repaired.** The docstring of `rowSumSize` now cites `Matrix.linfty_opNorm_def`, as 1.20 does; the declaration is in Mathlib/Analysis/Matrix/Normed.lean at the pin.

**Pass a, the question on "needs no flow law" in 4.14(c):** answered by the texts. SimultaneousArithmeticRealizationPartII §1.1(b) states "x ≤ y gives ent(x) ≤ ent(y) … and w + x ≤ w + y for every deck w" before its words "Under the flow laws", and 4.14(a) says that ent itself is defined for a flow satisfying the flow laws; the parenthesis of 4.14(c) stands inside "Under the flow laws" and says only that the proof of that comparison uses no law. Consistent; no remark.

## C01 — The unit added to ClassicalArithmeticCompletion does not name the declarations of the pinned Tau Ceti that prove the first half of its clause (i) over a discrete valuation ring

An implementer of §3.68 who follows its route proves ℓ(M/π^tM) = Σ_i min(λ_i, t) from the cyclic case, citing one Tau Ceti lemma (`TauCeti.length_quotSMulTop_eq_length_torsionBy`), and does not learn that the library already has the formula in the case the unit itself singles out ("every module of finite length over a discrete valuation ring is one of them"). In the pinned Tau Ceti, TauCeti/Algebra/Module/DiscreteValuationRing/ElementaryDivisors.lean proves, for a discrete valuation ring R with maximal ideal 𝔪 and M ≃ ∏_i R/𝔪^(e_i): `TauCeti.IsDiscreteValuationRing.length_quotient_pow_maximalIdeal_smul_top` (the length of M/𝔪^k M is Σ_i min(k, e_i)), `TauCeti.IsDiscreteValuationRing.finrank_pow_maximalIdeal_smul_top_quotient_smul_top` (𝔪^k M/𝔪^(k+1) M has dimension #{i : k < e_i}, the λ′_(k+1) of the unit) and `TauCeti.IsDiscreteValuationRing.exists_equiv_of_linearEquiv_pi_quotient_pow` (the exponents are determined up to reindexing). These are the special case of (i) and of "the type is determined by M" for a discrete valuation ring; the unit is stated for every principal ideal domain and prime element, so it is not a restatement and it stays. Concavity, the ratio form, (ii), the one-time criterion of (iii) and the exactness (iv) are in neither pinned library.

The smallest change: one sentence in the "To prove this" paragraph of the unit saying that over a discrete valuation ring the length formula and the count of the graded pieces are these three declarations, and their names at the end of its `*Needs:*` line (a module killed by a power of π is a module over the localisation of R at (π), so the general case reduces to them).

## N01 — The Locators line of 5.17 is the only one that does not say that its Lean statement is proved in the collection's development

Every other Locators line ends "proved in the collection's Lean development"; that of 5.17 names QBar, QGauge and QGauge.legal_ht and stops. The filed text (board issue 41560, "What the statuses mean") gives that status to every Lean statement restated, and legal_ht is one. Add the phrase for the legality statement.

## N02 — Five clause letters now head the laws of a notion whose definition stands in the section's opening paragraph

The Conventions say that every clause letter is kept, and consumers cite definitions by letter (the filed text of RestrictionToSynchronizedIntervalsPartII cites "§5(a)" for Ram(p)). In 1.5(a), 1.6(c), 1.6(d), 3.12(b) and 3.12(c) the definition (Ram, clip and μ_s, the restriction, split, sized) was filed inside the clause and is now in the paragraph above "**Statement.**", so the cited clause uses the notion without defining it. 1.2(a) and 1.6(a) already handle this with "The definitions above"; the same words at the head of these five clauses would do.

## N03 — The route of 4.14(d) names the second bullet of PressureLawsAndTaggedPacketsPartV §1.2(c) for an inequality that is in the third

The inequality used, rank(x, v, t) ≤ rank(y, v, t) + w·(ent(y + x) − ent(y)), is the first statement of the bullet that begins "Hence"; the second bullet is the form with a spectator b and a homomorphism φ, from which it follows at b = 0, φ = id. "second and third bullets" would point a reader to the line.

## Declarations of Suggested.lean

The file has no `variable`, `include` or `section` block; every binder is in the signature. I compared the elaborated type of each of the nine declarations, as recorded at this head, with its README statement; I ran no Lean.

| declaration | binders (elaborated) | README | instances and values | result |
| --- | --- | --- | --- | --- |
| `rowSumSize` (def, real body) | K a number field; m, n `Fintype`; value in `NNReal` | 1.20 | (1, i) over ℚ(i): 1 + 1 = 2 at both embeddings; the column (1; i): max(1, 1) = 1; m empty: the supremum over an empty product is 0 | agrees with 1.20 and its two Checks |
| `logHouse` (def) | K a number field | 1.1 | 1/2 ↦ log max(1, 1/2) = 0; 3 ↦ log 3 ≈ 1.0986; 0 ↦ 0 | agrees with the witness "log⁺ clips at 1" |
| `rowHt` (def) | as `rowSumSize`, value in ℝ | 1.1 | (1, i): log 2 ≈ 0.6931; no rows: log max(1, 0) = 0 | agrees |
| `Clears` (def) | b : K, A, r : ℝ | 1.2 | b = 2, A = (1/2) over ℚ, r = log 2: 2 ≠ 0, integral, 2·(1/2) = 1 integral, logHouse 2 = log 2 ≤ r, rowHt((1)) = 0 ≤ r: holds. b = 0 fails the first conjunct | agrees; without b ≠ 0 every price would be 0 |
| `commonPrice` (def) | α any type, one shape | 1.2 | α a point, A = (1/2): the set is [log 2, ∞), value log 2; α empty: the set is ℝ, `sInf` = 0 | agrees with the Check "The empty family" |
| `rowHt_mul_le` | l, m, n `Fintype` | 1.1(b) | A = B = (2) over ℚ: log 4 = log 2 + log 2; A = (1, i), B = (1; 1) over ℚ(i): AB = (1 + i), log √2 ≈ 0.3466 ≤ 0.6931 + 0; m empty: AB = 0, 0 ≤ 0 + 0 | true as typed |
| `rowHt_add_le` | m, n `Fintype` | 1.1(b) | A = B = (1): log 2 ≈ 0.6931 ≤ 0 + 1, and > 0, so a constant is needed; B = −A: 0 ≤ 1 | true as typed |
| `exists_clears_of_commonPrice_lt` | `[Finite α] [Nonempty α]` | 1.2(c) | α a point, A = (1/2), r = 0.7 > log 2: b = 2. α = ℕ₊, A_n = (1/n): no common b, the set is empty, `sInf` = 0 < 1 and no b exists, so `Finite` is needed and present. The set is upward closed (1.2(b)), which is what turns `sInf < r` into membership | true as typed |
| `commonPrice_mul_le` | `[Finite α] [Nonempty α]`; shapes l × m and m × n | 1.2(c) | A = B = ((1/2)): log 4 ≤ log 2 + log 2, equality | true as typed |

Headline theorems of the README (Summary): sizes and prices (1.1(b), 1.2(c)), stated by the four theorems; free bars (2.9(b), (d)), heights of decks (4.14(e), 4.15(c)), grading on pairs (5.19(b), (d)), each named in the module docstring as not statable, with the carrier it lacks. I found no length category at a scale, residue field of a scale, flow, deck or weight in these senses in the pinned Mathlib or Tau Ceti, so none of the three is statable and none is forced through a stand-in. Padding: none of the four theorems follows from one library lemma (each needs the laws of 1.20 at every embedding and the log⁺ estimates, or a common denominator and an ε-argument), and each of the five definitions is used by a stated theorem. No `set_option`, no `lemma`, no sorry'd data, no `#check`.

## The adversarial pass

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a), the two "exactly when" | r = −1; no rows | rowHt ≥ 0, so both sides are false at r < 0; no rows: 0 ≤ r exactly when r ≥ 0, the row condition empty | holds both ways | none |
| 1.1(b), scalar law | x = 2, A = (1); x = 1/2, A = (1) | log 2 = log 2 + 0; 0 ≤ 0 + 0 | holds, sharp | none |
| 1.2(b), "for α nonempty, commonPrice ≤ r" | α empty, r = −1 | the hypothesis holds vacuously and commonPrice = 0 > −1 | nonemptiness needed there, and stated | none |
| 1.2(b), sum of cleared matrices | a = b = 2, A = B = (1/2), r = s = log 2 | (ab)(A + B) = (4), rowHt = log 4 ≈ 1.386 ≤ 2 log 2 + 1 ≈ 2.386; logHouse(4) = log 4 | holds | none |
| 1.2 Checks | (1/2), (1/4) over ℚ | prices log 2 and log 4 (4 must divide b); log 4 = log 2 + log 2 | true | none |
| 1.3(a) | ab = 0 with a, b ≠ 0; ‖a‖ = ‖b‖ = 1/2 | 0 ≤ 1·1; max(1, 1/4) = 1 ≤ 1 | holds | none |
| 1.3(c), product identity | expand with a = dA, α = ⌊dA⌉, b = dB, β = ⌊dB⌉ | d(d·AB − ⌊dAB⌉) − [(a − α)β + a(b − β)] = d²AB − d⌊dAB⌉ + αβ − ab = αβ − d⌊dAB⌉; guards: bracket max(u + log d + v + 1, log d + u + v) + 1, whole log d + u + v + 3 | holds | none |
| 1.3(c), sum | d = 1, A = B = (1/2) | 1 − 1 − 1 = −1, weight 1 ≤ e² | holds | none |
| 1.4(a) | ℚ(i), b = (1, i), x = 1 + i | H = [[1, 1], [1, −1]], H′ = H/2, H′H = 1; c = (1, 1), Hc = (2, 0); abs(σx)² = (2² + 0²)/2 = 2; har = 2 > √2 | holds; the constant 2 is needed in the last bound | none |
| 1.4, the cost bound quoted from the library | s = scaleCost ≥ 2 | (1 + log n)² ≤ s², R ≤ s ≤ s²; 11s² ≤ s⁶ needs s⁴ ≥ 11, and 2⁴ = 16 | arithmetic holds | none |
| 1.5(b) | p = 2 | 1/2 ≤ 0.6931 ≤ 2 | holds | none |
| 1.6(b), (c) | a = 1, b = 2, t = 1; cell (1, 3/2); the band (1, 3) | ℓ = μ = 0.6931, ν = 0.5, μ/b = 0.3466 ≤ 0.5 ≤ 0.6931; self = 0.5·log(2.885) ≈ 0.5298 ∈ [0.25, 2]; μ_s = log 1.5 ≈ 0.4055, ν_s = 1/3, l·ν_s = 0.333 ≤ 0.4055 ≤ 0.5 = r·ν_s; log 3 ≈ 1.0986 > 1 | holds; the cap excludes (1, 3) | none |
| 1.7(c) | r ≤ u | bar moderate at r, hence at u (moderate passes to larger scales), against 1 ≺_v(u) bar | u < r forced | none |
| 1.20 | (1, i), its transpose, the identity on ∅ | 2, 1, 0 | Checks true | none |
| 1.21 | ℚ(i), ω = (1, i) | Ω⁻¹Ω computed entrywise = 1; ‖Ω‖ = 2, ‖Ω⁻¹‖ = 1; R(i) = [[0, −1], [1, 0]], entries ≤ 1·2·1 | holds | none |
| 2.8(c), (d) | ℤ/p³, ρ_1 = p | Ker_1 of length 1, Im_1 of length 2; dim ρ⁻¹(U) = dim Ker + dim(Im ⊓ U) = dim X − leak(Im, U); leak(ρ⁻¹U, ρ⁻¹V) = leak(U ⊓ Im, V) ≤ leak(U, V) | holds | none |
| 2.9(a) | t ≤ 0, t ≥ B, 0 ≤ t ≤ B | 0 = ρ_(B−t)(U), of dimension (B − (B − t))⁺m = 0; U on both sides; both of dimension tm | holds for every t | none |
| 2.9(b), concavity | ℤ/p ⊕ ℤ/p³; the minimum argument | depth 0, 2, 3, 4, 4; φ(2y − a) + φ(a) ≤ 2φ(y), φ(a) = 0, φ(y) minimal, so φ(y) ≤ 2φ(y) | holds; no Archimedean step | none |
| 2.9(c) | B ≤ s; 0 < s < B; ℤ/q with ρ = p | U ≤ ρ_s U ≤ ρ_B U = 0; s·dim U ≤ B·0; pM = M ≠ 0 with no B | holds; hypothesis needed | none |
| 2.9(d) | B < 0, B = 0; one time s; ℤ/p ⊕ ℤ/p⁵ | U = 0 and m·B = 0; (B − t)sm − (s − t)Bm = t(B − s)m; ℓ = 6, ℓ(pM) = 4, p³M ≠ 0 | holds; ρ_B(U) = 0 needed | none |
| 2.9, classical half (repaired) | ℤ/p ⊕ ℤ/p³; ℤ/p ⊕ ℤ/q | 2 summands, depth(1) = 2; second module excluded by the new hypothesis | true as repaired | none |
| 2.10(c), (e), (f) | (ℤ/p²)² → ℤ/p²; p on ℤ/p²; B = 0; r ≤ t | (2, 2), kernel (2, 1), image (2, 1); kernel of length 1 not free of length 2; both sides say dim ρ_t U = 0; dim ρ_r(fU) = (B − r)m − (B − t)m | holds | none |
| 3.11(a), (c), (d) | k², p the first projection, U = k·(1, 1); the diagonal view on k³; max for min | 1 + 1 − 1 = 1 = leak(p(U), U); slice(1, 2) = diag(0, 1, 0), rank 2 − 1; max forces id = P(a)P(b) = 0 | holds | none |
| 3.12(a) | g > G | tiny at G in R_G forces 0 | Check true | none |
| 3.13(c) | zero arrow, w = dim | 0 < dim U | retraction needed | none |
| 4.14(c), last inequality | reduce | ent x + ent(z + m·y) ≤ ent(x + m·y) + ent(z + flip x): the second form of the supplier's Ruzsa inequality at (flip x, z, m·y) | holds given the supplier | none |
| 4.14(d), both | the algebra | d·ent map(x, f) − rank_x ≤ d·ent map(y, f) − rank_y + d(2 ent(x + y) − ent x − ent y); the entropy form with y := x, b := 2m·y gives ent(x + x + 2m·y) ≤ ent(x + 2m·y) + δ(x); then 2[…] − (ent k + ent fx) − (ent l + ent fy) ≤ gap_2m(x, y) + 2δ(x) | holds given the supplier | none |
| 4.14(e) | against the grade clause of the supplier | e(d_q) = e(d_p) − ent(f∘σ_p), ent(f∘σ_p∘σ_q) = 0, so ent p̄ = ent k′ + ent map(p̄, f) | holds | none |
| 4.15(c) | sum the four bounds | ht k′ + ht y/#I + rebate + S[gap_m(k, k″) + gap_m(fx, fp̄)] + mass·gap_2m ≤ ht d_p + ε + (S + mass)·gap_2m(x, p̄) + 2Sδ(x) | holds | none |
| 4.15 Checks | S = 0; x = k = point(a) | 0 + 0·ent x = 0 with h ≥ 0; 0 ≤ 0 | true | none |
| 5.17, trivial gauge | labels = ∅, ρ_t = id, ht = dim, δ = 0, lip = 1 | dim pull = dim(U ⊓ V) = dim U − leak(U, V); rank–nullity with an empty sum | a gauge | none |
| 5.18(b) | p ∈ labels | dim red U − dim red(U ⊓ V) = D·leak(U, V) | holds | none |
| 5.19(b), rebate term | g = f∘fst + snd | D(leak(fU, V) + dim V) − leak(f red U, red V) − D·dim V | as stated | none |
| 5.19(c) | dimensions | dim where(red U, f, red V) = D·dim U − D·leak(fU, V) = dim red(where); leak(f red U, red V) + dim red V = D·dim(fU ⊔ V) | equalities hold | none |
| 5.19(d) | w = dim; w = dim² on two lines of a plane | modular equality; 0 + 4 > 1 + 1, and dim² fails the product axiom (4 > 2) | (d) uses the product axiom | none |
| §3.68 (i)–(iv) | ℤ/p ⊕ ℤ/p³; (iii) at s = 1 and at 1 < s < B; (iv) at B = 1, p on ℤ/p²; B = 0 | d = 0, 2, 3, 4, 4; (B − 1)sm − (s − 1)Bm = (B − s)m, at s = 1 the bound is the hypothesis; kernel and image of type (1¹), M of type (2); type (0^m) is 0 and d = 0 | holds | C01 (a citation, not the statement) |

Checks tested: the 56 Checks of 1.1–5.19, the seven witnesses of the Conventions and the four Checks of the unit; all true, and each negative Check names the wrong model it excludes.

## Supplier citations of the `*Needs:*` lines

The three HyperfiniteLengthCategories roadmaps were read in their accepted designs on the board, PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartV and SimultaneousArithmeticRealizationPartII at the heads of the pull requests that add them, ClassicalArithmeticCompletion on main. I read in full the sections the routes cite by clause (the notes name the clauses); for HyperfiniteLengthCategories 2.4, 2.5, 3.6, 3.7 and HyperfiniteLengthCategoriesPartIII 1.1, 2.4, 2.6, 3.10, 4.15 I opened the section and its heading and rely for the clauses on the two passes of round 1, which read them at the same designs.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets Conventions | yes (open head) | yes | "Embeddings": Arch K and har_σ; "Bands": 0 < a < b; "Fields": R_K |
| 1.4 | PressureLawsAndTaggedPackets §1.10 | yes (open head) | yes | headed "Batches and excess"; its bullet states the Hartley identification of K ⊗ ℝ with ℝ^(Arch K) and the sum of squares 2·abs(σ(y))² |
| 1.5 | HyperfiniteLengthCategories 2.4 | yes (accepted design on the board) | yes | germs and internal types, ★ |
| 1.5 | HyperfiniteLengthCategories 2.5 | yes (accepted design on the board) | yes | transfer |
| 1.5 | HyperfiniteLengthCategories 3.6 | yes (accepted design on the board) | yes | internal maps, finiteness, the index (internal cardinality) |
| 1.5 | HyperfiniteLengthCategories 3.7 | yes (accepted design on the board) | yes | hyper arithmetic and internal arrays |
| 1.6 | PressureLawsAndTaggedPackets Conventions | yes (open head) | yes | "Embeddings": Arch K and har_σ; "Bands": 0 < a < b; "Fields": R_K |
| 1.6 | HyperfiniteLengthCategories 2.4 | yes (accepted design on the board) | yes | germs and internal types, ★ |
| 1.6 | HyperfiniteLengthCategories 2.5 | yes (accepted design on the board) | yes | transfer |
| 1.6 | HyperfiniteLengthCategories 3.6 | yes (accepted design on the board) | yes | internal maps, finiteness, the index (internal cardinality) |
| 1.6 | HyperfiniteLengthCategories 3.7 | yes (accepted design on the board) | yes | hyper arithmetic and internal arrays |
| 1.6 | HyperfiniteLengthCategoriesPartII 1.2 | yes (accepted design on the board) | yes | (b) v(⊥) = 2; (c) linear order of scales; (d) moderate and tiny, moderate passes to larger scales |
| 1.7 | HyperfiniteLengthCategories 2.5 | yes (accepted design on the board) | yes | transfer |
| 1.7 | HyperfiniteLengthCategories 3.6 | yes (accepted design on the board) | yes | internal maps, finiteness, the index (internal cardinality) |
| 1.7 | HyperfiniteLengthCategoriesPartII 1.1 | yes (accepted design on the board) | yes | laws of orders of magnitude |
| 1.7 | HyperfiniteLengthCategoriesPartII 1.2 | yes (accepted design on the board) | yes | (b) v(⊥) = 2; (c) linear order of scales; (d) moderate and tiny, moderate passes to larger scales |
| 1.7 | HyperfiniteLengthCategoriesPartII 4.12 | yes (accepted design on the board) | yes | (a) light sets, subsets; (b) residue sums |
| 2.8 | HyperfiniteLengthCategoriesPartIII 2.4 | yes (accepted design on the board) | yes | length categories at a scale |
| 2.8 | HyperfiniteLengthCategoriesPartIII 2.6 | yes (accepted design on the board) | yes | zones and their lattice |
| 2.8 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (accepted design on the board) | yes | (c) rank–nullity and products; (d) modular law, D(U, V) = dim(U ⊔ V) − dim V; (e) dim where |
| 2.8 | HyperfiniteLengthCategoriesPartIII 2.8 | yes (accepted design on the board) | yes | (a) monotonicity, dim U ≤ dim V + D(U, V); (b) the triangle laws |
| 2.8 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (accepted design on the board) | yes | (c) U ≤ V with dim V ≤ dim U gives U = V; dim U = 0 iff U = ⊥ |
| 2.8 | HyperfiniteLengthCategoriesPartIII 3.10 | yes (accepted design on the board) | yes | descending wire maps, binary products |
| 2.8 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (accepted design on the board) | yes | (a) maps equal when they agree at ⊤; (b) image and preimage; (c) rank–nullity; (d) D(f(U), V) = D(U, f⁻¹V) |
| 2.8 | HyperfiniteLengthCategoriesPartIII 3.14 | yes (accepted design on the board) | yes | (a) subobjects as objects, quotients; (b) leakage of images and preimages |
| 2.9 | HyperfiniteLengthCategoriesPartII 3.9 | yes (accepted design on the board) | yes | (c) a legal map R_G → R_G attains its maximum on [a, b] |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (accepted design on the board) | yes | (c) U ≤ V with dim V ≤ dim U gives U = V; dim U = 0 iff U = ⊥ |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (accepted design on the board) | yes | (a) maps equal when they agree at ⊤; (b) image and preimage; (c) rank–nullity; (d) D(f(U), V) = D(U, f⁻¹V) |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.14 | yes (accepted design on the board) | yes | (a) subobjects as objects, quotients; (b) leakage of images and preimages |
| 2.9 | ClassicalArithmeticCompletion §3.4 | yes (main) | yes | uniqueness of invariant factors, by the dimensions of π^(i−1)T/π^iT |
| 2.9 | ClassicalArithmeticCompletion §3.41 | yes (main) | yes | structure theorem, invariant-factor form |
| 2.9 | ClassicalArithmeticCompletion Layer 3 (its section on torsion lengths and modules of type (B^m)) | the unit this change adds as §3.68; Layer 3 on main ends at §3.67 | yes | cited by layer and title on this line, by §3.68 elsewhere (see the repair of round 1, C01 and C02) |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (accepted design on the board) | yes | (a) maps equal when they agree at ⊤; (b) image and preimage; (c) rank–nullity; (d) D(f(U), V) = D(U, f⁻¹V) |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (accepted design on the board) | yes | (a) injective maps keep dim; (c) the endomorphisms form a ring |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.14 | yes (accepted design on the board) | yes | (a) subobjects as objects, quotients; (b) leakage of images and preimages |
| 3.11 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (accepted design on the board) | yes | (c) U ≤ V with dim V ≤ dim U gives U = V; dim U = 0 iff U = ⊥ |
| 3.11 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (accepted design on the board) | yes | (a) maps equal when they agree at ⊤; (b) image and preimage; (c) rank–nullity; (d) D(f(U), V) = D(U, f⁻¹V) |
| 3.11 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (accepted design on the board) | yes | (a) injective maps keep dim; (c) the endomorphisms form a ring |
| 3.12 | HyperfiniteLengthCategoriesPartII 1.1 | yes (accepted design on the board) | yes | laws of orders of magnitude |
| 3.12 | HyperfiniteLengthCategoriesPartII 1.2 | yes (accepted design on the board) | yes | (b) v(⊥) = 2; (c) linear order of scales; (d) moderate and tiny, moderate passes to larger scales |
| 3.12 | HyperfiniteLengthCategoriesPartII 2.6 | yes (accepted design on the board) | yes | (a) R_G, val; distinct elements differ by a non-tiny amount |
| 3.12 | HyperfiniteLengthCategoriesPartIII 1.1 | yes (accepted design on the board) | yes | precisions |
| 3.12 | HyperfiniteLengthCategoriesPartIII 2.8 | yes (accepted design on the board) | yes | (a) monotonicity, dim U ≤ dim V + D(U, V); (b) the triangle laws |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.10 | yes (accepted design on the board) | yes | descending wire maps, binary products |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (accepted design on the board) | yes | (a) maps equal when they agree at ⊤; (b) image and preimage; (c) rank–nullity; (d) D(f(U), V) = D(U, f⁻¹V) |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.14 | yes (accepted design on the board) | yes | (a) subobjects as objects, quotients; (b) leakage of images and preimages |
| 3.13 | HyperfiniteLengthCategoriesPartII 4.12 | yes (accepted design on the board) | yes | (a) light sets, subsets; (b) residue sums |
| 3.13 | HyperfiniteLengthCategoriesPartIII 2.6 | yes (accepted design on the board) | yes | zones and their lattice |
| 3.13 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (accepted design on the board) | yes | (c) rank–nullity and products; (d) modular law, D(U, V) = dim(U ⊔ V) − dim V; (e) dim where |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (accepted design on the board) | yes | (c) U ≤ V with dim V ≤ dim U gives U = V; dim U = 0 iff U = ⊥ |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.10 | yes (accepted design on the board) | yes | descending wire maps, binary products |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (accepted design on the board) | yes | (a) maps equal when they agree at ⊤; (b) image and preimage; (c) rank–nullity; (d) D(f(U), V) = D(U, f⁻¹V) |
| 3.13 | HyperfiniteLengthCategoriesPartIII 4.15 | yes (accepted design on the board) | yes | hyperfinite products and meets |
| 3.13 | HyperfiniteLengthCategoriesPartIII 4.17 | yes (accepted design on the board) | yes | a weight: w ≥ 0, grading, w(U × V) ≤ w(U) + w(V); (a) equality on products, w(f(U)) ≤ w(U); (c) dim is a weight |
| 4.14 | PressureLawsAndTaggedPackets §1.7 | yes (open head) | yes | flows, contexts, Q_c, ent_c, Dom, requests and rebates |
| 4.14 | PressureLawsAndTaggedPackets §1.8 | yes (open head) | yes | the flow laws, with Q(v, 0, exact read of f at depth d) ≤ d·ent(f) |
| 4.14 | PressureLawsAndTaggedPacketsPartV §1.1 | yes (open head) | yes | decks, push, retime, prod, point, support; (c) sums, map, flip |
| 4.14 | PressureLawsAndTaggedPacketsPartV §1.2 | yes (open head) | yes | opens "Let F satisfy the flow laws"; (c) data processing with its entropy form; (d) entropy of sums; (e) Ruzsa in three forms; (f) the defect |
| 4.14 | SimultaneousArithmeticRealizationPartII §1.1 | yes (open head) | yes | (a) budgets; (b) the preorder, laws stated for every flow, then 0 ≤ x and Dom under the flow laws; (c) packets; (d) good flows; (e) packing |
| 4.14 | SimultaneousArithmeticRealizationPartII §1.2 | yes (open head) | yes | (d) blocks and rows, #I times ent, δ and rank |
| 4.15 | SimultaneousArithmeticRealizationPartII §1.1 | yes (open head) | yes | (a) budgets; (b) the preorder, laws stated for every flow, then 0 ≤ x and Dom under the flow laws; (c) packets; (d) good flows; (e) packing |
| 4.15 | SimultaneousArithmeticRealizationPartII §1.2 | yes (open head) | yes | (d) blocks and rows, #I times ent, δ and rank |
| 4.16 | PressureLawsAndTaggedPackets §1.7 | yes (open head) | yes | flows, contexts, Q_c, ent_c, Dom, requests and rebates |
| 4.16 | PressureLawsAndTaggedPacketsPartV §1.1 | yes (open head) | yes | decks, push, retime, prod, point, support; (c) sums, map, flip |
| 4.16 | SimultaneousArithmeticRealizationPartII §1.1 | yes (open head) | yes | (a) budgets; (b) the preorder, laws stated for every flow, then 0 ≤ x and Dom under the flow laws; (c) packets; (d) good flows; (e) packing |
| 5.17 | HyperfiniteLengthCategoriesPartII 2.6 | yes (accepted design on the board) | yes | (a) R_G, val; distinct elements differ by a non-tiny amount |
| 5.17 | HyperfiniteLengthCategoriesPartII 4.12 | yes (accepted design on the board) | yes | (a) light sets, subsets; (b) residue sums |
| 5.17 | HyperfiniteLengthCategoriesPartIII 2.4 | yes (accepted design on the board) | yes | length categories at a scale |
| 5.17 | HyperfiniteLengthCategoriesPartIII 3.14 | yes (accepted design on the board) | yes | (a) subobjects as objects, quotients; (b) leakage of images and preimages |
| 5.17 | HyperfiniteLengthCategoriesPartIII 4.17 | yes (accepted design on the board) | yes | a weight: w ≥ 0, grading, w(U × V) ≤ w(U) + w(V); (a) equality on products, w(f(U)) ≤ w(U); (c) dim is a weight |
| 5.18 | HyperfiniteLengthCategoriesPartII 4.12 | yes (accepted design on the board) | yes | (a) light sets, subsets; (b) residue sums |
| 5.18 | HyperfiniteLengthCategoriesPartIII 2.6 | yes (accepted design on the board) | yes | zones and their lattice |
| 5.18 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (accepted design on the board) | yes | (c) rank–nullity and products; (d) modular law, D(U, V) = dim(U ⊔ V) − dim V; (e) dim where |
| 5.18 | HyperfiniteLengthCategoriesPartIII 2.8 | yes (accepted design on the board) | yes | (a) monotonicity, dim U ≤ dim V + D(U, V); (b) the triangle laws |
| 5.18 | HyperfiniteLengthCategoriesPartIII 4.15 | yes (accepted design on the board) | yes | hyperfinite products and meets |
| 5.18 | HyperfiniteLengthCategoriesPartIII 4.17 | yes (accepted design on the board) | yes | a weight: w ≥ 0, grading, w(U × V) ≤ w(U) + w(V); (a) equality on products, w(f(U)) ≤ w(U); (c) dim is a weight |
| 5.19 | HyperfiniteLengthCategoriesPartII 4.12 | yes (accepted design on the board) | yes | (a) light sets, subsets; (b) residue sums |
| 5.19 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (accepted design on the board) | yes | (c) rank–nullity and products; (d) modular law, D(U, V) = dim(U ⊔ V) − dim V; (e) dim where |
| 5.19 | HyperfiniteLengthCategoriesPartIII 4.17 | yes (accepted design on the board) | yes | a weight: w ≥ 0, grading, w(U × V) ≤ w(U) + w(V); (a) equality on products, w(f(U)) ≤ w(U); (c) dim is a weight |

Citations by section sign in the routes, the Conventions and the contracts were checked against the same sections. PrismAPI is defined in PressureLawsAndTaggedPacketsPartIII §3.7 and stated to hold in its §3.8, as the Scope says. The sections compared only (UnboundedOperators §1.5, GraphConnectivityAndFlows §4.1, SlopesOfHermitianVectorBundles §§1.4 and 1.5, EntropyAndSourceCoding) are roadmaps on main.

## Dependency check

```
depcheck: 140 roadmaps, 694 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); SimultaneousArithmeticRealizationPartII (#8905 at 31ebd7a)
sections: 0 finding(s) against b6a30aec110e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The three open heads are the ones round 1 read, so the sections cited there have not moved. The check does not resolve the citations of the three HyperfiniteLengthCategories roadmaps, which exist nowhere in the repository (first section above).

## Verified sound

- Declarations read: 9 of 9 in `Suggested.lean` (5 definitions with real bodies, 4 theorems with `sorry`), each against its README statement and its elaborated type; all true as typed; no padding; the three headlines that are not statable are named in the module docstring with what each lacks. Both imported modules exist at the pin.
- Targets read: all 21 sections of the README (1.1–1.7, 1.20, 1.21, 2.8–2.10, 3.11–3.13, 4.14–4.16, 5.17–5.19), every clause and route, the Summary's four headline statements against their sections, and the unit `additions/torsion-lengths-type-bm.md`. No false statement found.
- Checks tested: 67 (56 Checks, 7 witnesses, 4 of the unit), all true.
- Locators verified: 28. OAI26TSF: §7.5.5 and Definition 7.52 (p. 160), §10.2.1 (p. 277), Definition 10.13 with the two height requirements after it (p. 279), Definitions 10.19 (p. 282) and 10.20 (p. 283), §16.1 (p. 436), 16.1.2 and Definitions 16.1–16.2 (p. 437), 16.3 (p. 438), 16.4–16.6 and Example 16.7 (p. 439), 16.8 (p. 440), 16.9 (p. 441), 16.11 (p. 442), §16.3 (p. 446), 16.14 (p. 447). OAI26BSD: §3.4.1 and Definitions 3.28–3.29 (pp. 50–51), 3.30 (p. 51), 3.31–3.33 (p. 52), 3.81 (p. 104). Con25PID: Theorem 5.7 and its proof (p. 16), Example 5.32 (p. 23). Printed page numbers were read from the running heads (OAI26TSF lines 7946, 21789, 22294; OAI26BSD line 2459; Con25PID lines 892, 943) and agree with the page positions. OAI26lib: the one file available, RC/Square/Station.lean, is at the commit 25d68c0 that the README names. Each comparison sentence of 1.1, 1.4, 1.6, 1.7, 2.8, 2.9, 4.15, 5.17 and 5.19 says what the manuscript says at its locator (the cost with the factor 1/n; K standard in M2 and internally finite in M1; the prime menu with 2 and the ramified primes; the cap in [.54, .58] and nt integral; the bound Ctν log(2/λ); the action T_t with transitions T_t → id; the suffix as subobject; the two height requirements; separation with rebate and the projection deficit).
- Pinned declarations: 27 of Mathlib and 4 of Tau Ceti named in the README and the unit were found at the pin under the names given; the statements I opened and compared are `NumberField.house` (the norm of the canonical embedding), `NumberField.house_mul_le`, `IsLocalization.exist_integer_multiples_of_finite` (for a `Finite` index), `Real.sInf_of_not_bddBelow`, `abs_sub_round`, `round_neg_two_inv`, `Matrix.linfty_opNorm_def`, `Matrix.linfty_opNNNorm_mul`, `Matrix.linfty_opNorm_mulVec`, `CompleteOrthogonalIdempotents`, `NumberField.basisMatrix`, `NumberField.house.basis_repr_norm_le_const_mul_house` (for 𝓞 K and Mathlib's basis), `Module.free_of_flat_of_isLocalRing` (finite and flat over a local ring), `Module.Baer.injective`, `TauCeti.length_quotSMulTop_eq_length_torsionBy`, `TauCeti.house_eq_numberField_house`, `Matrix.mulHeight` (TauCeti/NumberTheory/Height/Matrix.lean, the entry height). Three further Tau Ceti declarations bear on the unit (C01).
- Sibling citations checked: 79 items of the `*Needs:*` lines (table above), and the clause-level citations of the routes of Layers 2–5 against the suppliers' clauses. All found, all state what is used.
- Supplier addition: on main, Layer 3 of ClassicalArithmeticCompletion ends at §3.67, a `###` heading followed by the layer's Examples and Dependencies; the README on main does not contain the string 3.68, and neither open revision of that roadmap adds a §3.68 to it. The unit has the form of §3.67 (heading, statement, hypothesis line, source paragraph in parentheses, "To prove this", Checks, `*Needs:*` with links to its §§3.4 and 3.41), carries no record line and no gap, and cites Con25PID only at Theorem 5.7 (p. 16), which the supplier's §3.4 already cites, and Example 5.32 (p. 23), which this README cites. That roadmap's `Suggested.lean` states headline theorems and has no signature for §3.4 or §3.41, so the unit owes no declaration. The statement is general (every principal ideal domain and prime element). CohomologyComparisons §5.5, the one other section on main titled with torsion lengths, compares étale and crystalline cohomology and states none of (i)–(iv).
- Ownership: no `Suggested.lean` on main or at an open head declares `rowSumSize`, `logHouse`, `rowHt`, `Clears` or `commonPrice`; no roadmap on main or open states rolling actions, free bars or clearing prices (the three other READMEs that match those words are RestrictionSpacesOfStationsPartIII, which cites this roadmap, and two that use "free" and "bar" in other senses). Every consumer named under "Downstream consumers", the five later parts of the family and the three roadmaps of the Summary exist as board packages, open pull requests or roadmaps on main.
- Policy: the change is the package folder alone (README, `Suggested.lean`, `additions.json`, the unit, `metadata.toml`, two reports); no pull-request number, process narrative, machine path, gap or "must provide" in the README, the Lean file or the unit; every section has a `*Needs:*` line, a status and locators by file and declaration name, with no line numbers.
- Filed text: 26 sections compared (Scope, the statuses, Owned elsewhere, Notation, §§1–19, the three additions, Why it matters, Known sources); departures: none. The rows `corrected: F03` (4.14(c), (d), "Under the flow laws") and the row corrected in round 1 (the classical half of 2.9) were checked against their findings: gap_m(x, 0) = ent x needs ent 0 = 0, a law of ent that the supplier proves under the flow laws, and the filed classification of §9 speaks of the modules of its addition, which are finitely generated and killed by a power of π, so the repaired wording is the filed hypothesis. The additions filed for §§1 and 4 are stated here as 1.20 and 1.21 with a sentence on where they belong, the addition of §9 is placed at the end of the supplier's Layer 3: moved, as the reports of the package record. The common denominator of filed §2 is carried as the Mathlib lemma the filed text itself names. The Summary names the three end goals of the filed "Why it matters" in its own words.

Source independence: 14 passages compared with 3 sources (the comparison sentences of 1.1, 1.4, 1.6, 1.7, 2.8, 2.9, 4.15, 5.17, 5.19 and the statement of 5.17(b) against OAI26TSF and OAI26BSD at their locators; the classical half of 2.9 and the source paragraph, statement and route of the unit against Con25PID), none shared beyond formulas and runs of at most five words of standard terms; largest share OAI26lib, 21 of 42 source citations; contents compared with OAI26lib only through the 33 file paths the README gives (one file readable): sections draw on one to three files each, Layer 1 on four folders and Layer 3 on two, not in folder order; the order of sections inside each layer is forced by their `*Needs:*` lines.
Research link: The Summary places this vocabulary under one step of the machine-written formal proofs (OpenAI, 2026) on zeros of elliptic L-functions, rank against order of vanishing, and finiteness of Tate–Shafarevich groups; its notions restate OAI26TSF §§7.5.5, 10.2.1, 16.1 and OAI26BSD §3.4.1. Rests on the README and on those passages, which I read.
Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics, and importance and fit for the OpenAI mathematics collection, whose library and two unrefereed 2026 preprints carry every headline. Field: mathematics (number fields, modular lattices with dimension). No cited author matches the pull request's author. 1.20, 1.21 and §3.68 are textbook facts.

## Not verifiable

- OAI26lib beyond RC/Square/Station.lean: the other 32 files the Locators lines name are not among the texts available to this review, so their declaration lists, the statement that the library proves Calibrates with d = 6 through a kit of cost 10(1 + log n_K)² + R_K, and the filed status "proved in the collection's Lean development" for the sections outside 1.5 and 1.7 were not opened. The statements were checked as mathematics; the status stays as filed.
- The three HyperfiniteLengthCategories roadmaps were read as accepted designs on the board; ids and statements may change before they reach the repository.
- The legality of the map φ in the route of 2.9(b), as a map R_G → R_G to which HyperfiniteLengthCategoriesPartII §3.9(c) applies: the route asserts it from the legality clauses of 2.8, and the library file that proves it was not readable.
- Elaboration: I ran no Lean; the binder comparison rests on the recorded elaborated types of the nine declarations at this head.

## Source issues

- none

## For the human reviewers

- **Suppliers not yet in the repository.** HyperfiniteLengthCategories and its Parts II and III are accepted designs on the board only; 62 items of the `*Needs:*` lines of Layers 1, 2, 3 and 5 cite them and cannot resolve until they have pull requests.
- **A filed supplier this board does not cite.** The filed text (board issue 41560, §§1, 2, 4) places the row-sum size and the comparison of coordinates in LinearFormsInLogarithms §§3.2–3.3; the README states them as 1.20 and 1.21 and names that roadmap only in words.
- **Licence.** The sources are the openai/math repository at commit 25d68c0 (Apache-2.0 per the filed text; machine-written, unrefereed). `rowHt` and `commonPrice` of `Suggested.lean` bear the names of its RC/Square/RowHt.lean and RowPrice.lean, which were not readable for comparison.
- **Not tested.** OAI26lib has the largest share of the locators (21 of 42) and one of its files was readable: wording and arrangement were not compared with the others (`sources.toml`, entry OAI26lib).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "aa6fb4028bafdd084d219f7aca710d1121a9ac05", "job": "RT-RestrictionSpacesOfStations~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x69"} -->
