<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45706#issuecomment-8077357162 -->
Review (claude) of ad1d2bc

Verdict: accepted

**Source independence:** 29 passages compared with 4 sources, none shared beyond one six-word phrase; largest share OAI26lib, 21 of 42 source citations; contents compared with OAI26lib (its folder list, 8 of 29 files opened) and OAI26TSF: independent.

**Research link:** vocabulary for one step of the assemblies of OpenAI (2026), *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q* and *Finiteness of Tate–Shafarevich groups* (OAI26BSD §3.4.1, OAI26TSF §16.1); classical counterparts in modules over a PID (Con25PID). Rests on the README's Summary and the sources read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance and fit: the headlines are carried by the OpenAI collection's library (openai/math; 8 files read). Field: mathematics (number fields, modular lattices, entropy inequalities). Cited authors do not match the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: I found no false, vacuous, unowned or overclaimed statement in the README, the Lean file or the unit added to ClassicalArithmeticCompletion, and the package carries the filed text section by section. `Suggested.lean` elaborates with `sorry` as its only warning, none of its four theorems closes with one tactic, and every cited library name exists at the pins. There are three small corrections (a page number, the title of a cited supplier section, and one citation of the added section by description instead of its id) and one format note, none blocking.

## C01 — The comparison of costs through B = (τ(ω_i)) stands on p. 438 of the manuscript, not on p. 437

A reader who opens the Tate–Shafarevich manuscript at the page given in the comparison of 1.4 ("M2 Definition 16.2 (p. 437) compares costs through B = (τ(ω_i)) and ‖B‖_∞‖B⁻¹‖_∞") finds only the first lines of Definition 16.2 there. The definition begins at the foot of p. 437 (OAI26TSF line 21834) and the paragraph that introduces B, its invertibility and the bound by log(‖B‖_∞‖B⁻¹‖_∞) is on p. 438 (OAI26TSF lines 21846–21854, after the page marker at line 21839).

The smallest change: in the comparison of 1.4 write "M2 Definition 16.2 and the paragraph after it (pp. 437–438)". The comparison of 1.1 (the cost of an integral matrix) may keep p. 437, where the definition begins, or take the same range; the References entry and the manifest's locator would then read "Definitions 16.1–16.2, pp. 437–438".

## C02 — PressureLawsAndTaggedPackets §1.10 is titled "Batches and excess"; the README calls it "the Hartley coordinates"

The Conventions ("§1.10 the Hartley coordinates"), the Scope ("bands, Arch K, R_K and the Hartley coordinates … §§1.7, 1.8 and 1.10") and the supplier contract ("§1.10 the Hartley coordinates as a real coordinate system on K ⊗ ℝ") describe §1.10 of that roadmap by a subject its heading does not have, so a reader who looks for a section on Hartley coordinates finds batches, tags and the excess. What 1.4 uses is there: the Hartley coordinate itself is defined in that roadmap's Conventions, and the first bullet of its §1.10 states that the coordinates (har_σ)_σ identify K ⊗ ℝ with ℝ^(Arch K) and that the squares at σ and σ̄ sum to 2|σ(y)|². So the citation holds; only its description misleads.

The smallest change: describe it as "§1.10 (batches and excess; its first bullet identifies K ⊗ ℝ with ℝ^(Arch K) by the Hartley coordinates and gives the sum of squares at σ and σ̄)" in the three places.

## C03 — The needs line of 2.9 cites the added section by its layer and a description, while every other place cites ClassicalArithmeticCompletion §3.68

The needs line of 2.9 reads "ClassicalArithmeticCompletion Layer 3 (its section on torsion lengths and modules of type (B^m) over a principal ideal domain)", whereas the classical half of 2.9, the locators of 2.10, the Dependencies of Layer 2, the Scope and the supplier contract all write §3.68. One section thus has two citations, and the one that schedules the work names a whole layer of 67 sections. The unit carries the id 3.68, which that layer takes on main (its last unit is §3.67, and no sentence of that README mentions 3.68).

The smallest change, once the unit stands in the supplier: write "ClassicalArithmeticCompletion §§3.4, 3.41 and 3.68" on the needs line of 2.9, as the Dependencies paragraph already does.

## N01 — The three HyperfiniteLengthCategories roadmaps are cited without the section sign on the needs lines

The needs lines and Dependencies paragraphs write `HyperfiniteLengthCategoriesPartIII 3.12`, one id per item with the name repeated, which the Conventions announce; the house style writes a sign (`§`, `§§`). Several of those ids coincide with ids of this roadmap (1.1, 1.2, 2.8, 3.12, 3.13), so the sign would also make each line read unambiguously at a glance. Would the author restore the sign (`HyperfiniteLengthCategoriesPartIII §§3.9, 3.12 and 3.14`) when those three roadmaps have READMEs to cite?

## Questions for the author

- The unit for ClassicalArithmeticCompletion §3.68 comes without a Lean declaration, on the ground that the supplier's `Suggested.lean` states only its headline theorems. The characterisation (iii) is statable at the pins (`Module.length`, `Submodule.torsionBy`, quotients by π^t). Is it meant to stay a README section only? I did not test a signature, so this is a question, not a request.

## Verified sound

**Principles.** No route-specific shortcut, no re-planned roadmap, no upward or cyclic supply (dependency check below), no computational algorithm, no sorry'd data, no `set_option`, no machine path, no pull-request number or date of process in the README, the Lean file, the unit or the manifest. `metadata.toml` has `topic = "math.NT"` and `core = true`, which fits what the roadmap builds.

**Elaboration.** `lake env lean` on `packages/RestrictionSpacesOfStations/Suggested.lean`, run from the content checkout: four warnings, each "declaration uses `sorry`" (the four theorems), nothing else. The nine elaborated types carry the binders of the README statements (`[Field K] [NumberField K]`, `Fintype` index types, `[Finite α] [Nonempty α]` for the two price theorems); the file has no section variables, so none can be lost.

**One-tactic probe (all four theorems).** On a copy, each `sorry` was replaced by `first | rfl | simp | infer_instance | simp [rowHt, rowSumSize, commonPrice, Clears, logHouse]`: all four fail ("unsolved goals"). No declaration restates a definition, mirrors a Check or computes a value. No padding.

**Headline theorems.** From the Summary: (1) sizes and prices; (2) concavity of depth and the free-bar criterion at one time; (3) kernels and the height inequality for decks in a good flow; (4) the grading on pairs for weights and gauges. (1) is stated (`rowHt_mul_le`, `rowHt_add_le`, `exists_clears_of_commonPrice_lt`, `commonPrice_mul_le`, with `rowSumSize`, `logHouse`, `rowHt`, `Clears`, `commonPrice`, all with real bodies). (2)–(4) are named in the module docstring as not statable, each with its missing carriers; I confirmed that neither pinned library has length categories at a scale, the residue fields R_G, flows, decks or packets (the three HyperfiniteLengthCategories roadmaps exist only as accepted designs on the board; the three flow roadmaps only as open pull requests), so the docstring's reason holds and nothing is stated in their place.

**Backticked names of this roadmap.** `rowSumSize`, `logHouse`, `rowHt`, `Clears`, `commonPrice`, `rowHt_mul_le`, `rowHt_add_le`, `exists_clears_of_commonPrice_lt`, `commonPrice_mul_le`: all nine are declared. The library's own names (RC/…, ER/… declaration lists) are in plain type and said to be the library's.

**Library names at the pins (42, all found by `#check` in two test files).** Mathlib: `NumberField.house`, `NumberField.house_mul_le` (NumberTheory/NumberField/House.lean), `NumberField.Embeddings.card`, `Matrix.linfty_opNorm_def`, `Matrix.linfty_opNNNorm_def`, `Matrix.linfty_opNNNorm_mul`, `Matrix.linfty_opNorm_mulVec` (Analysis/Matrix/Normed.lean), `IsLocalization.exist_integer_multiples_of_finite` (RingTheory/Localization/Integer.lean), `Real.sInf_of_not_bddBelow`, `round`, `abs_sub_round`, `round_eq_zero_iff` (x ∈ Ico (−1/2) (1/2), as the contract says), `round_two_inv`, `round_neg_two_inv` (Algebra/Order/Round.lean), `Algebra.discr_not_zero_of_basis`, `Algebra.discr_eq_det_embeddingsMatrixReindex_pow_two` (RingTheory/Discriminant.lean), `Algebra.leftMulMatrix`, `Algebra.leftMulMatrix_eq_repr_mul` (entry = `b.repr (x * b j) i`, as 1.21 says), `Algebra.leftMulMatrix_injective` (LinearAlgebra/Matrix/ToLin.lean), `NumberField.basisMatrix`, `NumberField.inverse_basisMatrix_mulVec_eq_repr` (NumberTheory/NumberField/EquivReindex.lean), `NumberField.house.basis_repr_norm_le_const_mul_house`, `Real.log_le_sub_one_of_pos`, `Real.one_sub_inv_le_log_of_pos`, `Real.log_le_self`, `Real.log_two_gt_d9` (0.6931471803 < log 2), `Nat.ceil`, `IsIdempotentElem.one_sub`, `CompleteOrthogonalIdempotents`, `GaloisConnection`, `Submodule.gc_map_comap`, `Module.length`, `Module.Baer.injective`, `Module.free_of_flat_of_isLocalRing`. Tau Ceti: `TauCeti.length_quotSMulTop_eq_length_torsionBy` (RingTheory/Length/Kernel.lean; hypothesis `Module.length R M ≠ ⊤`, which the unit's modules satisfy), `TauCeti.house` (a field of characteristic 0), `TauCeti.house_eq_numberField_house` (NumberTheory/Height/House.lean), `Matrix.mulHeight` (NumberTheory/Height/Matrix.lean; over admissible absolute values, another object than `rowHt`, as the Scope says).

**Sources: the seeded sample (15 targets) and the unit.** Printed pages equal page positions in both manuscripts (running heads read).

- 1.2: OAI26BSD Definition 3.29 begins p. 50 (line 2451) and its cost of an integral matrix is on p. 51 (lines 2474–2479): supports "asks a moderate cost of integral matrices". Library: RC/Square/RowPrice.lean read; all 18 names of the locator list are declared; `Clear`, `commonPrice`, `commonPrice_exists`, `commonPrice_mul` state what 1.2 states.
- 1.4: OAI26TSF Definition 16.2 (p. 437, see C01) and OAI26BSD Definition 3.29 (p. 51: moderation of the log⁺ of the largest entries of B and B⁻¹): supported. Library: RC/Square/Kit.lean read; the 13 names exist; `Kit` has the fields of 1.4 and `Calibrates` quantifies over Galois number fields.
- 1.5: library only; RC/Square/Station.lean (kits, kitCost, dg, rd, Ram, dg_ge, rd_nonneg, cost_nonneg) read and matching. Fields.lean and HPrime.lean not opened.
- 1.7: OAI26TSF 16.1.2 (p. 437, lines 21819–21833): K standard, prime menu with 2 and the ramified primes, 1/n and (log N)/n negligible at the fine scale: as the comparison says. OAI26BSD Definition 3.29 (p. 51): internally finite Galois extension with log D, R_K and the basis bounds moderate. Library: RC/Square/Station.lean read in full: `Ambient` (k, kit, totally complex, K0 with 1 ≤ K0 ≼ 1), `Settings` (the conditions of (c), `roomy := false`), `roof`, `r_small`, `g_small`, `n_pos`, `Fits`, `Params`, `mat`, `ent`, `area` as stated.
- 1.20: no manuscript locator; Mathlib names checked; the definition agrees with RC/Square/RowHt.lean (`rowHt` as log⁺ of the largest row sum over Arch K × rows), read.
- 2.8: OAI26TSF §7.5.5 (p. 160, lines 7951–7964): an action T_t by length-preserving equivalences with transitions T_t → id, towers on bars: as the comparison says.
- 2.9: OAI26BSD Definition 3.29 (pp. 50–51) and OAI26TSF §7.5.5 (p. 160): lengths multiplied by the width, the suffix as subobject of the exact sequence of a subdivided bar: supported. Con25PID Theorem 5.7, p. 16 (line 893; the proof counts dim of π^(i−1)T/π^iT) and Example 5.32, p. 23 (line 1427; the number of cyclic prime-power summands is the invariant ω_A(T)): supported as worded. Library: RC/HX/BarDepth.lean read; the 18 names exist; `depth_concave` and `free_of_one` state (b) and the one-time criterion of (d) with exactly the README's hypotheses.
- 3.11, 3.12: OAI26TSF Definition 16.3 (p. 438, lines 21862–21875): μ = tλ, ν = t(1/a − 1/b), fine rank, radial partition giving a direct sum: supported. Library: RC/Lens/Sized.lean read (`Sized` = radial view on [s.a, s.b], k ≥ 0, val k ≼ 1, rank slice = k·res μ_s on cells).
- 3.13, 4.16, 5.18: library only; files not opened this round (see Not verifiable).
- 4.14, 4.15: OAI26TSF §10.2.1 begins p. 277 (line 13827); Definition 10.13 and the two height requirements are on p. 279 (lines 13912–13932): the quantity 2e(x − y) − e(x) − e(y) and the factor 1 − e₁₅⁻¹ are there. Library: RC/Flow/Height.lean read; the 21 names exist; `Quote`, `b` and `b_grade` state 4.15(a) and (c) with m > 0, S ≥ 0, x full, k a kernel.
- 5.19: OAI26TSF §7.5.5 (p. 160, lines 7985–7998): the separation axiom with rebate and its use through the shear: supported; the README's sentence is its own. Library: ER/QBar/Rebate.lean read; the nine names exist; `ht_whereIn` is the displayed inequality of (b).
- 5.17 (touched by the same locators): Definitions 10.19 (p. 282, line 14078) and 10.20 (p. 283, line 14093): correct.

**Adversarial pass** (values computed by me; the sampled targets, the headlines and the unit).

| Statement | Instances | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(b) product law, `rowHt_mul_le` | A = (1, i), B = (1, 1)ᵀ over ℚ(i); empty middle index | AB = (1 + i): log⁺√2 = 0.3466 ≤ log 2 + 0 = 0.6931; empty middle index: AB = 0, 0 ≤ sum of two nonnegatives | holds | none |
| 1.1(b) sum law, `rowHt_add_le` | A = B = (1) over ℚ; A = −B | log 2 = 0.6931 ≤ 0 + 1; log⁺0 = 0 ≤ 1; route constant log 2 ≤ 1 | holds, constant needed | none |
| 1.2 `Clears`, prices | (1/2), (1/4) over ℚ; b = 0 | b ∈ 2ℤ∖0, least level log 2 = 0.6931; (1/4): log 4 = 1.3863 = 2·0.6931; b = 0 would clear at 0 | Checks true; b ≠ 0 excludes the zero model | none |
| 1.2(b) sum of cleared matrices | a at r, b at s | (ab)(A + B) = b(aA) + a(bB): rowHt ≤ max(s + r, r + s) + 1; logHouse(ab) ≤ r + s | holds | none |
| 1.2(c) `exists_clears_of_commonPrice_lt` | α = Unit, A = (1/2), r = 0.7; α = ∅; α = ℕ, A_n = (1/n) | set [log 2, ∞), b = 2 works at 0.7; α = ∅: set ℝ, sInf 0, conclusion vacuous; α = ℕ: set empty, sInf ∅ = 0 < 1 and no b | holds; finiteness needed; holds also for α = ∅ (hypothesis kept as filed) | none |
| 1.2(c) `commonPrice_mul_le` | A = B = (1/2) | log 4 ≤ log 2 + log 2, equality; α = ∅: 0 ≤ 0 | holds, sharp | none |
| 1.4 kit of ℚ(i) | b = (1, i), embeddings (id, conj) | H = [[1, 1], [1, −1]], H′ = H/2, H′H = 1, entries ≤ 1 = e⁰; scaleCost = 2 + log 2 + (log 4)/2 = 3.386 | Check true | none |
| 1.4(a) bounds | z = 1 + i | \|z\|² = (har_σ² + har_σ̄²)/2 = (4 + 0)/2 = 2; har = 2 > √2, ≤ 2\|z\| | constants 1 and 2 as stated; constant 1 in the last bound would fail | none |
| 1.4 library constant | s = scaleCost ≥ 2 | 10(1 + log n)² + R ≤ 10s² + s ≤ 11s²; 11s² ≤ s⁶ iff s⁴ ≥ 11, and 2⁴ = 16 | holds | none |
| 1.5(b) | p = 2 | log 2 = 0.6931 ∈ [1/2, 2]; ℚ(i): d = −4, rd = (log 4)/2 = log 2, Ram only at 2 | holds | none |
| 1.6 (touched by 3.12) | a = 1, b = 2, t = 1 | ℓ = μ = 0.6931, ν = 0.5, self = 0.5·log(2.8854) = 0.5298; μ/b = 0.3466 ≤ 0.5 ≤ 0.6931; 0.25 ≤ 0.5298 ≤ 2 | Check true | none |
| 1.7(c) | r ≤ u | bar moderate at r would be moderate at u, against 1 ≺_v(u) bar; ent = 2·1·N, area = 2N² | u < r forced | none |
| 1.20 N | (1, i) and its transpose over ℚ(i); identity on ∅ | N = 2 and 1; N(1) = 0 on the empty index set, 1 otherwise; N((x)) = H(x) | holds; rows not columns pinned | none |
| 1.21 (used by 1.4) | basis (1, i) | Ω = [[1, i], [1, −i]], det −2i, Ω⁻¹ = [[1/2, 1/2], [−i/2, i/2]], norms 2 and 1; R(i) = [[0, −1], [1, 0]], entries ≤ 1·2·1 | holds | none |
| 2.8(c), (d) | ℤ/p³, ρ_1 = p | Ker_1 = p²ℤ/p³ (length 1), Im_1 = pℤ/p³ (length 2), 1 + 2 = 3; f⁻¹(U + fV) = f⁻¹U + V for linear f; non-example: the shift on k² moves the zone k(1, 0) | holds; stability of zones excludes the shift | none |
| 2.9(a) | t ≤ 0, t ≥ B, 0 ≤ t ≤ B | U ⊓ Ker_t and ρ_(B − t)U: 0 and 0; U and U; both of dimension tm with one inside the other | holds in all three ranges | none |
| 2.9(b) concavity route | minimum y of φ, 2y ≤ a + b | midpoint inequality gives φ(2y − a) + φ(a) ≤ 2φ(y), so φ(y) ≤ φ(2y − a) ≤ 2φ(y), φ(y) ≥ 0; ℤ/p ⊕ ℤ/p³: depth 0, 2, 3, 4, 4 | holds | none |
| 2.9(d) one time | ℤ/p ⊕ ℤ/p⁵, B = 3, m = 2, s = 1; algebra | ℓ = 6, ℓ(pM) = 4 ≥ 4, p³M ≠ 0: not free; (B − t)sm − (s − t)Bm = t(B − s)m (B = 5, s = 2, t = 1, m = 1: 8 − 5 = 3 = 1·3·1) | ρ_B(U) = 0 needed; route sound | none |
| 2.9(c) | ℚ_p/ℤ_p; U ≤ ρ_s U with 0 < s < B | pM = M ≠ 0 with no B; s·dim U ≤ B·depth(s) = 0 | hypothesis needed; holds | none |
| 3.11(c), (d) | P(x) = diag([x ≥ 1], [x ≥ 2], [x ≥ 3]); max instead of min | slice(1, 2) = diag(0, 1, 0), rank 2 − 1; (e_r − e_l)² = e_r − 2e_l + e_l; with max, id = P(a)P(b) = 0 | holds; min pinned | none |
| 3.11(a) leak formula | p = first projection of k², U = k(1, 1) | 1 + 1 − 1 = 1 = dim p(U) − dim(p(U) ⊓ U) = 1 − 0 | holds | none |
| 3.12 | g > G; exact split | leak tiny at G is 0, so ⊆ₐ[g] is ≤; leak 0 gives exact additivity; dim X = res(log 2) for the slot ((1, 2), 1) | Checks true | none |
| 3.13(c) | f = 0, w = dim | w(f(U)) = 0 < dim U; with g∘f = id, w(fU) ≤ w(U) = w(g f U) ≤ w(fU) | retraction needed; holds | none |
| 4.14(c) | y = 0; m = 0; Ruzsa form | gap_m(x, 0) = 2 ent x − ent x − 0; gap_0(point 0, y) = 0 − log 2 < 0; last inequality ⇔ ent x + ent(z + m·y) ≤ ent(x + m·y) + ent(z + flip x), the second form of PressureLawsAndTaggedPacketsPartV §1.2(e) at (flip x, z, m·y) | holds; m ≥ 1 needed | none |
| 4.14(d) | point decks; the sum | all terms 0; d·ent map(x) − rank_x ≤ d·ent map(y) − rank_y + d(2 ent(x + y) − ent x − ent y); second: LHS ≤ 2 ent(x + 2m·y) + 2δ(x) − ent x − ent y | holds | none |
| 4.15(c) | x = k = point(a); S = 0; the sum of the route | 0 + 0 + 0 ≤ 0 + 0; b⁰ = 0; ht k′ + ht y/#I + rebate + (S + mass)·gap_2m + 2Sδ ≤ ht d_p + ε + … | holds | none |
| 4.16 | point(5) and the fresh packet on {0, 1} over ℤ | ent(point(φ5) + z) = ent z ≤ ent(map(x, φ) + z): point(5) ≤ x; 5 ∉ {0, 1}: not under | under is strictly stronger | none |
| 5.17 | labels = ∅, ρ_t = id, ht = dim, δ = 0, lip = 1 | dim pull = dim(U ⊓ V) = dim U − leak(U, V); grading = rank–nullity | a gauge exists (not vacuous) | none |
| 5.18(a), (b) | p ∈ labels; p ∉ labels | dim red_p U = D·dim U; leak(red U, red V) ≤ D·dim U − D·dim(U ⊓ V); both sides 0 off the labels | holds | none |
| 5.19(b), (c) | f = id | term = D·leak(U, V) − leak(red U, red V) = dim(red U ⊓ red V) − dim red(U ⊓ V) ≥ 0; with ht U = ht V = 0 the term is squeezed to 0 and dimensions force equality of red_p(where) and where(red, f, red) | holds | none |
| 5.19(d) | w = dim²; w = dim | lines U ≠ V in a plane: 0 + 4 > 1 + 1; for dim the modular law is an equality; route: w(where) ≤ w(ker(U × V, g)), w(g(U × V)) = w(fU ⊔ V) | holds for weights; product axiom needed | none |
| Unit §3.68 (i) | ℤ/p ⊕ ℤ/p³ | λ′ = (2, 1, 1); d = 0, 2, 3, 4, 4 = Σ min(λ_i, t) | holds | none |
| Unit (iii) | B = 3, m = 2, ℤ/p ⊕ ℤ/p⁵; B = 0; s = 1 | fails only because p³M ≠ 0; B = 0: d ≡ 0 iff M = 0; (B − 1)sm − (s − 1)Bm = (B − s)m | holds with π^B M = 0 | none |
| Unit (iv) | B = 1, M = ℤ/p², f = p; S = ℤ/p³, ideal pS | kernel and image ℤ/p, M of type (2): π^B M = 0 needed; g(p) ∈ ann(p²) = pS, so g is a multiplication | holds | none |

**Duplication audit.** By object, over main, the open roadmap pull requests and the pinned libraries: the row-sum size over the embeddings, row heights of matrices and clearing prices have no other owner ("row height" elsewhere is the height of a row vector; Tau Ceti's `Matrix.mulHeight` is a projective height over all places); rolling actions, free bars, radial views, quotes and gauges in this sense occur only in this family; types (B^m) and torsion lengths are stated in no roadmap, and Tau Ceti has only the step ℓ(M/rM) = ℓ(M[r]), which the unit cites. LinearFormsInLogarithms §3.2 on main states the house and its laws and no matrix size, so 1.20 and 1.21 restate nothing; that roadmap may not be cited as a supplier, and the two sections say where they belong. No `Suggested.lean` I can read declares a name in `TauCetiRoadmap.RestrictionSpacesOfStations`. No open pull request changes this roadmap, drops an id it cites, or adds the id 3.68 to ClassicalArithmeticCompletion; the three flow roadmaps it cites are new roadmaps in open pull requests and are read at their heads.

Overlap check: read SimultaneousArithmeticRealizationPartII, PressureLawsAndTaggedPacketsPartV, PressureLawsAndTaggedPackets (and, for the homonyms, the headings of PressureLawsAndTaggedPacketsPartIV, SimultaneousArithmeticRealizationPartIV and ActivationOfProjectedProducts); nothing shared: decks, entropy, budgets, packets and good flows are theirs and cited; gaps, kernels of decks, quotes and the height b are stated only here.

**Supplier-order audit.** Dependency check:

```
depcheck: 137 roadmaps, 678 edges, 0 problem(s)
```

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets; PressureLawsAndTaggedPacketsPartV; SimultaneousArithmeticRealizationPartII
sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

(pull-request numbers and commit ids removed from the first line.) Every supplier is on main or earlier in the merge order. The package leaves no gap: the three planned statements are written, as ClassicalArithmeticCompletion §3.68 (the unit) and as 1.20 and 1.21 here.

**Supplier citations of the needs lines** (each opened where the third column says; 78 rows).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.4 | PressureLawsAndTaggedPackets §1.10 | head of the open pull request that adds it | yes | titled 'Batches and excess'; its first bullet has the identification with ℝ^(Arch K) and the sum of squares (C02) |
| 1.5 | HyperfiniteLengthCategories 2.4 | accepted design on the board | yes | germs of bounded support, internal types, ★ |
| 1.5 | HyperfiniteLengthCategories 2.5 | accepted design on the board | yes | transfer of equalities and connectives at a stage |
| 1.5 | HyperfiniteLengthCategories 3.6 | accepted design on the board | yes | internal maps, finiteness, the index |
| 1.5 | HyperfiniteLengthCategories 3.7 | accepted design on the board | yes | hyper arithmetic by ★, hlog among the internal functions |
| 1.6 | HyperfiniteLengthCategories 2.4 | accepted design on the board | yes | germs of bounded support, internal types, ★ |
| 1.6 | HyperfiniteLengthCategories 2.5 | accepted design on the board | yes | transfer of equalities and connectives at a stage |
| 1.6 | HyperfiniteLengthCategories 3.6 | accepted design on the board | yes | internal maps, finiteness, the index |
| 1.6 | HyperfiniteLengthCategories 3.7 | accepted design on the board | yes | hyper arithmetic by ★, hlog among the internal functions |
| 1.6 | HyperfiniteLengthCategoriesPartII 1.2 | accepted design on the board | yes | (b) v(⊥) = 2; (c) linear order, G < G′ iff 1 ≺_v(G) v(G′); (d) moderate and tiny |
| 1.7 | HyperfiniteLengthCategories 2.5 | accepted design on the board | yes | transfer of equalities and connectives at a stage |
| 1.7 | HyperfiniteLengthCategories 3.6 | accepted design on the board | yes | internal maps, finiteness, the index |
| 1.7 | HyperfiniteLengthCategoriesPartII 1.1 | accepted design on the board | yes | the four relations; (b) their laws |
| 1.7 | HyperfiniteLengthCategoriesPartII 1.2 | accepted design on the board | yes | (b) v(⊥) = 2; (c) linear order, G < G′ iff 1 ≺_v(G) v(G′); (d) moderate and tiny |
| 1.7 | HyperfiniteLengthCategoriesPartII 4.12 | accepted design on the board | yes | (a) light sets, subsets, moderate cardinality; (b) residue sums |
| 2.8 | HyperfiniteLengthCategoriesPartIII 2.4 | accepted design on the board | yes | length categories at a scale: pins, zones, arrows |
| 2.8 | HyperfiniteLengthCategoriesPartIII 2.6 | accepted design on the board | yes | (a) zones, least element ⊥; (d) where; (e) dim |
| 2.8 | HyperfiniteLengthCategoriesPartIII 2.7 | accepted design on the board | yes | (c) rank–nullity, products; (d) D(U, V) = dim(U ⊔ V) − dim V; (e) dim where |
| 2.8 | HyperfiniteLengthCategoriesPartIII 2.8 | accepted design on the board | yes | (a) monotonicity of D, dim U ≤ dim V + D(U, V); (b) triangle laws |
| 2.8 | HyperfiniteLengthCategoriesPartIII 3.9 | accepted design on the board | yes | (c) dim 0 only for ⊥; U ≤ V with dim V ≤ dim U gives U = V |
| 2.8 | HyperfiniteLengthCategoriesPartIII 3.10 | accepted design on the board | yes | (a) descending arrows; (b) dim(U × V) = dim U + dim V |
| 2.8 | HyperfiniteLengthCategoriesPartIII 3.12 | accepted design on the board | yes | (a) maps equal when equal on elements, graphs; (b) Galois connection; (c) rank–nullity; (d) D(f(U), V) = D(U, f⁻¹V) |
| 2.8 | HyperfiniteLengthCategoriesPartIII 3.14 | accepted design on the board | yes | (a) subobjects as objects, quotients, kernel of the projection; (b) D under images and relations |
| 2.9 | HyperfiniteLengthCategoriesPartII 3.9 | accepted design on the board | yes | (c) a legal map attains its maximum on [a, b] |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.9 | accepted design on the board | yes | (c) dim 0 only for ⊥; U ≤ V with dim V ≤ dim U gives U = V |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.12 | accepted design on the board | yes | (a) maps equal when equal on elements, graphs; (b) Galois connection; (c) rank–nullity; (d) D(f(U), V) = D(U, f⁻¹V) |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.14 | accepted design on the board | yes | (a) subobjects as objects, quotients, kernel of the projection; (b) D under images and relations |
| 2.9 | ClassicalArithmeticCompletion §3.4 | main | yes | uniqueness of invariant factors; the count of π^(i−1)T/π^iT is in its source note |
| 2.9 | ClassicalArithmeticCompletion §3.41 | main | yes | structure theorem, invariant-factor form |
| 2.9 | ClassicalArithmeticCompletion Layer 3 (section on torsion lengths and type (B^m)) | main | yes, as the unit of this package | the unit this package adds as §3.68; cited by layer and description here (C03) |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.12 | accepted design on the board | yes | (a) maps equal when equal on elements, graphs; (b) Galois connection; (c) rank–nullity; (d) D(f(U), V) = D(U, f⁻¹V) |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.13 | accepted design on the board | yes | (c) the endomorphisms form a ring |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.14 | accepted design on the board | yes | (a) subobjects as objects, quotients, kernel of the projection; (b) D under images and relations |
| 3.11 | HyperfiniteLengthCategoriesPartIII 3.9 | accepted design on the board | yes | (c) dim 0 only for ⊥; U ≤ V with dim V ≤ dim U gives U = V |
| 3.11 | HyperfiniteLengthCategoriesPartIII 3.12 | accepted design on the board | yes | (a) maps equal when equal on elements, graphs; (b) Galois connection; (c) rank–nullity; (d) D(f(U), V) = D(U, f⁻¹V) |
| 3.11 | HyperfiniteLengthCategoriesPartIII 3.13 | accepted design on the board | yes | (c) the endomorphisms form a ring |
| 3.12 | HyperfiniteLengthCategoriesPartII 1.1 | accepted design on the board | yes | the four relations; (b) their laws |
| 3.12 | HyperfiniteLengthCategoriesPartII 1.2 | accepted design on the board | yes | (b) v(⊥) = 2; (c) linear order, G < G′ iff 1 ≺_v(G) v(G′); (d) moderate and tiny |
| 3.12 | HyperfiniteLengthCategoriesPartII 2.6 | accepted design on the board | yes | (a) R_G, val; distinct elements differ by a non-tiny amount |
| 3.12 | HyperfiniteLengthCategoriesPartIII 1.1 | accepted design on the board | yes | (a) precisions, vanishing at a precision |
| 3.12 | HyperfiniteLengthCategoriesPartIII 2.8 | accepted design on the board | yes | (a) monotonicity of D, dim U ≤ dim V + D(U, V); (b) triangle laws |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.10 | accepted design on the board | yes | (a) descending arrows; (b) dim(U × V) = dim U + dim V |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.12 | accepted design on the board | yes | (a) maps equal when equal on elements, graphs; (b) Galois connection; (c) rank–nullity; (d) D(f(U), V) = D(U, f⁻¹V) |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.14 | accepted design on the board | yes | (a) subobjects as objects, quotients, kernel of the projection; (b) D under images and relations |
| 3.13 | HyperfiniteLengthCategoriesPartII 4.12 | accepted design on the board | yes | (a) light sets, subsets, moderate cardinality; (b) residue sums |
| 3.13 | HyperfiniteLengthCategoriesPartIII 2.6 | accepted design on the board | yes | (a) zones, least element ⊥; (d) where; (e) dim |
| 3.13 | HyperfiniteLengthCategoriesPartIII 2.7 | accepted design on the board | yes | (c) rank–nullity, products; (d) D(U, V) = dim(U ⊔ V) − dim V; (e) dim where |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.9 | accepted design on the board | yes | (c) dim 0 only for ⊥; U ≤ V with dim V ≤ dim U gives U = V |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.10 | accepted design on the board | yes | (a) descending arrows; (b) dim(U × V) = dim U + dim V |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.12 | accepted design on the board | yes | (a) maps equal when equal on elements, graphs; (b) Galois connection; (c) rank–nullity; (d) D(f(U), V) = D(U, f⁻¹V) |
| 3.13 | HyperfiniteLengthCategoriesPartIII 4.15 | accepted design on the board | yes | (c) block formulas for kernels and images |
| 3.13 | HyperfiniteLengthCategoriesPartIII 4.17 | accepted design on the board | yes | weights: legal, ≥ 0, grading, product; (a)–(c) |
| 4.14 | PressureLawsAndTaggedPackets §1.7 | head of the open pull request that adds it | yes | flows, contexts, Q, ent, Dom, requests, rebates |
| 4.14 | PressureLawsAndTaggedPackets §1.8 | head of the open pull request that adds it | yes | flow laws, with Q(v, 0, exact(d, f)) ≤ d·ent(f) |
| 4.14 | PressureLawsAndTaggedPacketsPartV §1.1 | head of the open pull request that adds it | yes | decks, push, map, flip, prod, retime, point, support, independent sum |
| 4.14 | PressureLawsAndTaggedPacketsPartV §1.2 | head of the open pull request that adds it | yes | (a) rank, ent, Full; (c) data processing and its entropy form; (d) entropy of sums; (e) three forms of the Ruzsa inequality; (f) defect |
| 4.14 | SimultaneousArithmeticRealizationPartII §1.1 | head of the open pull request that adds it | yes | (a) budgets; (b) preorder, 0 ≤ x, Dom gives ≤; (c) packets; (d) good flows; (e) packing |
| 4.14 | SimultaneousArithmeticRealizationPartII §1.2 | head of the open pull request that adds it | yes | (d) blocks and rows, factors #I |
| 4.15 | SimultaneousArithmeticRealizationPartII §1.1 | head of the open pull request that adds it | yes | (a) budgets; (b) preorder, 0 ≤ x, Dom gives ≤; (c) packets; (d) good flows; (e) packing |
| 4.15 | SimultaneousArithmeticRealizationPartII §1.2 | head of the open pull request that adds it | yes | (d) blocks and rows, factors #I |
| 4.16 | PressureLawsAndTaggedPackets §1.7 | head of the open pull request that adds it | yes | flows, contexts, Q, ent, Dom, requests, rebates |
| 4.16 | PressureLawsAndTaggedPacketsPartV §1.1 | head of the open pull request that adds it | yes | decks, push, map, flip, prod, retime, point, support, independent sum |
| 4.16 | SimultaneousArithmeticRealizationPartII §1.1 | head of the open pull request that adds it | yes | (a) budgets; (b) preorder, 0 ≤ x, Dom gives ≤; (c) packets; (d) good flows; (e) packing |
| 5.17 | HyperfiniteLengthCategoriesPartII 2.6 | accepted design on the board | yes | (a) R_G, val; distinct elements differ by a non-tiny amount |
| 5.17 | HyperfiniteLengthCategoriesPartII 4.12 | accepted design on the board | yes | (a) light sets, subsets, moderate cardinality; (b) residue sums |
| 5.17 | HyperfiniteLengthCategoriesPartIII 2.4 | accepted design on the board | yes | length categories at a scale: pins, zones, arrows |
| 5.17 | HyperfiniteLengthCategoriesPartIII 3.14 | accepted design on the board | yes | (a) subobjects as objects, quotients, kernel of the projection; (b) D under images and relations |
| 5.17 | HyperfiniteLengthCategoriesPartIII 4.17 | accepted design on the board | yes | weights: legal, ≥ 0, grading, product; (a)–(c) |
| 5.18 | HyperfiniteLengthCategoriesPartII 4.12 | accepted design on the board | yes | (a) light sets, subsets, moderate cardinality; (b) residue sums |
| 5.18 | HyperfiniteLengthCategoriesPartIII 2.6 | accepted design on the board | yes | (a) zones, least element ⊥; (d) where; (e) dim |
| 5.18 | HyperfiniteLengthCategoriesPartIII 2.7 | accepted design on the board | yes | (c) rank–nullity, products; (d) D(U, V) = dim(U ⊔ V) − dim V; (e) dim where |
| 5.18 | HyperfiniteLengthCategoriesPartIII 2.8 | accepted design on the board | yes | (a) monotonicity of D, dim U ≤ dim V + D(U, V); (b) triangle laws |
| 5.18 | HyperfiniteLengthCategoriesPartIII 4.15 | accepted design on the board | yes | (c) block formulas for kernels and images |
| 5.18 | HyperfiniteLengthCategoriesPartIII 4.17 | accepted design on the board | yes | weights: legal, ≥ 0, grading, product; (a)–(c) |
| 5.19 | HyperfiniteLengthCategoriesPartII 4.12 | accepted design on the board | yes | (a) light sets, subsets, moderate cardinality; (b) residue sums |
| 5.19 | HyperfiniteLengthCategoriesPartIII 2.7 | accepted design on the board | yes | (c) rank–nullity, products; (d) D(U, V) = dim(U ⊔ V) − dim V; (e) dim where |
| 5.19 | HyperfiniteLengthCategoriesPartIII 4.17 | accepted design on the board | yes | weights: legal, ≥ 0, grading, product; (a)–(c) |
| ClassicalArithmeticCompletion §3.68 (the unit) | its own §3.4 and §3.41 | main | yes | linked by their headings, as that README links its sections |

**The unit for ClassicalArithmeticCompletion.** It is placed at the end of Layer 3 (after §3.67, before the layer's Examples), as a `###` heading like §3.67, with the next free id; its source paragraph has the supplier's form and a locator that README already gives at §3.4 (Conrad, Theorem 5.7, p. 16), and Example 5.32, p. 23 is given by this README; its needs line links §§3.4 and 3.41 by their headings, as that layer's units do. It carries no record line and no gap. It is general (every principal ideal domain and prime element, not a discrete valuation ring), belongs with the structure theorem of that layer, and its route is visible: (i) from the decomposition, (ii) from π^n M = 0, (iii) by the concavity computed in the table, (iv) by self-injectivity of R/(π^B). No list line is added to the supplier.

**Completeness.** Every section has its hypotheses, a needs line and locators; each layer has its Dependencies paragraph, which agrees with the needs lines; the order of layers is forced (1.2 needs 1.1; 1.5 needs 1.2 and 1.4; 1.7 needs 1.5 and 1.6; 2.9 and 2.10 need 2.8; 3.12 needs 1.6 and 3.11; 4.15 and 4.16 need 4.14; 5.17 needs 2.8 and 2.9; 5.18 and 5.19 need 5.17). All Checks I evaluated (41) are true and each separates the definition from a named wrong variant.

**Downstream use** (the statements named by the filed "Why it matters": station parameters, radial views and gauges).

- Downstream use: station parameters z (1.7(d)), 6 clauses: internal station field → 1.5 with HyperfiniteLengthCategories §2.4; internal kit → 1.4 by ★ (1.5); scales and their order → HyperfiniteLengthCategoriesPartII §1.2; moderate, light → HyperfiniteLengthCategoriesPartII §§1.2, 4.12; internal primes and Ram → 1.5; fit → 1.7(d).
- Downstream use: a radial view sized on a slot (3.12), 5 clauses: object of a length category at G → HyperfiniteLengthCategoriesPartIII §§2.4, 3.9; End(X) a ring → HyperfiniteLengthCategoriesPartIII §3.13(c); slot, cell, μ_s → 1.6; rank → HyperfiniteLengthCategoriesPartIII §3.12; res and val → HyperfiniteLengthCategoriesPartII §2.6.
- Downstream use: a gauge and its grading on pairs (5.17(b), 5.19(b)), 7 clauses: cold and hot length categories → HyperfiniteLengthCategoriesPartIII §2.4; rolling action → 2.8(a); free bar of length D → 2.9; weight → HyperfiniteLengthCategoriesPartIII §4.17; leakage → HyperfiniteLengthCategoriesPartIII §§2.7, 2.8; residue sum over light labels → HyperfiniteLengthCategoriesPartII §4.12(b); where(U, f, V) and f(U) ⊔ V → HyperfiniteLengthCategoriesPartIII §2.6.

In Lean none of the three is statable at the pins (the carriers above are in neither library), which the module docstring says; the statable headline is stated, and the probe above showed nothing the README hides.

**Copyright, licences and scope.** Wording: 29 passages put beside their sources (13 of OAI26TSF, 6 of OAI26BSD, 2 of Con25PID, and the declarations and docstrings of 8 library files against the README's prose and the docstrings of `Suggested.lean`); the longest shared run is the six words "lengths scale by the width of" (2.9 against OAI26TSF line 21796), a phrase the mathematics forces; formulas apart, nothing is reproduced. Arrangement: the manuscripts are cited out of their order (§7.5.5 in Layers 2 and 5, §10.2.1 in Layers 4 and 5, §16.1 in Layers 1 and 3); the library's folders do not map one to one onto the layers (Layer 1 draws on Square, Glaze, Lens and Analytic; Layer 3 on RankCircuits/Lens and EllipticRank/HX; 1.5 and 1.7 share one file), and the order is the one the needs lines force. Reuse: no table, figure or list is taken over.

Source independence: 29 passages compared with 4 sources, none shared beyond one six-word phrase; largest share OAI26lib, 21 of 42 source citations; contents compared with OAI26lib (its folder list, 8 of 29 files opened) and OAI26TSF: independent.

Research link: vocabulary for one step of the assemblies of OpenAI (2026), *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q* and *Finiteness of Tate–Shafarevich groups* (OAI26BSD §3.4.1, OAI26TSF §16.1); classical counterparts in modules over a PID (Con25PID). Rests on the README's Summary and the sources read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance and fit: the headlines are carried by the OpenAI collection's library (openai/math; 8 files read). Field: mathematics (number fields, modular lattices, entropy inequalities). Cited authors do not match the pull request's author.

Filed text: 19 sections, the scope paragraph and the three additions compared; departures: none (4.14(c) and (d) are carried as corrected: F03 of the design review; the additions filed for the roadmap on linear forms in logarithms stand in 1.20 and 1.21 because that roadmap may not be cited as a supplier, and the filed common denominator of board issue 41560, §2, is taken from Mathlib; the addition filed "after §3.41" stands at the end of that layer as §3.68; the filed short numbers of the family's suppliers are followed to the ids those texts have now; "house" of the filed text is `logHouse` here, said in the Conventions). Beyond the filed text and checked: 1.1(c), 1.4(b), 3.11(d), 5.19(d), the Checks, `Suggested.lean`.

## Not verifiable

- OAI26lib: 21 of the 29 library files named in the locator lines were not opened this round (among the sampled targets: Square/Fields.lean and HPrime.lean for 1.5, Square/Roof.lean for 1.7, HX/Roll.lean, RollOps.lean and Bar.lean for 2.8 and 2.9, Lens/Projector.lean, Radial.lean, Eye.lean and Split.lean for 3.11 and 3.12, EllipticRank/HX/Lucid.lean and ZoneImage.lean for 3.13, Flow/Rebate.lean and Marginal.lean for 4.14 and 4.16, QBar/Reduction.lean and Flat.lean for 5.18 and 5.19). The manifest records one file of the library; I read seven more from the authors' repository at the recorded commit, and in all eight every declaration name the README lists exists. For the others the declaration lists are unchecked by me; the mathematics of those sections was recomputed above and does not rest on them.
- The three HyperfiniteLengthCategories roadmaps exist only as accepted designs on the board; their cited sections were read there, and their ids may still move before they reach the roadmap repository.
- Whether the collection's Lean development compiles ("proved in the collection's Lean development") was not tested: nothing was built, as the README says.

Automatic checks set aside as false positives: the four citation leads "found nowhere" (the three HyperfiniteLengthCategories roadmaps, which exist as accepted designs on the board and stand earlier in the merge order, and ClassicalArithmeticCompletion §3.68, which is the unit this package adds).

## Source issues

- none

## For the human reviewers

- Licence: `rowHt`, `commonPrice` and the statements `rowHt_add_le`, `commonPrice_mul_le` of `packages/RestrictionSpacesOfStations/Suggested.lean` agree in name or content with openai/math, lean/OAI/NumberTheory/RankCircuits/Square/RowHt.lean and RowPrice.lean (Apache-2.0 per the filed text); binder names and definition bodies differ.
- Licence: the README restates, as the filed text asks, definitions and statements of 29 files of that library, with their declaration names listed in plain type under each section.
- Not tested: OAI26lib has the largest share of the locators (21 of 42); 8 of its 29 cited files were read, so the wording and declaration lists of the other 21 were not compared.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ad1d2bc75a8a974868c61401493e7cd7d93d7e1f", "job": "REV-PKG-RestrictionSpacesOfStations", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x69"} -->
