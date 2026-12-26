<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45706#issuecomment-8080906739 -->
Red team round 2 pass b (claude) of aa6fb40

Verdict: accepted

**Source independence:** 9 passages compared with 4 sources, none shared (longest common run 8 words, on the radial partition in 3.11); largest share OAI26lib, 19 of 40 section-level source citations; contents compared with OAI26lib only through the file paths the README gives (one file readable): 21 sections from seven folders, the layers as the filed text prescribes and the order forced by the Needs lines of Layers 3 and 5.

**Research link:** The README's Summary and OAI26TSF §16.1 with OAI26BSD §3.4.1 place this vocabulary under one step of the machine-written formal proofs (OpenAI, 2026) on zeros of elliptic L-functions, rank against order of vanishing, and finiteness of Tate–Shafarevich groups; it rests on the README and on those passages, read this round.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance for the OpenAI collection, whose Lean library and two unrefereed 2026 preprints carry every headline here. Field: mathematics (number fields, modular lattices with a dimension). No cited author matches the pull request's author.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding; one small correction and two format notes, none blocking. The one finding of round 1 that asked for a change of mathematics (the classical half of 2.9) is repaired, and the repairs introduced no error. The finding on the unsigned citations of the three HyperfiniteLengthCategories roadmaps was answered "not actionable in this package"; the reason given still holds at this head and the finding is not raised again. Every statement of the 21 sections, of `Suggested.lean` and of the unit added to ClassicalArithmeticCompletion was recomputed, and the supplier sections were read again at their present heads.

## Earlier remarks, one by one

- **Pass b, F01 (P2), the classical half of 2.9: repaired.** The paragraph (README line 340) now opens "With ρ_t multiplication by π^t (t ∈ ℕ) on a finitely generated module M killed by a power of π, over a principal ideal domain R with prime π". The refuting instance ℤ/p ⊕ ℤ/q is excluded; on ℤ/p ⊕ ℤ/p³ the paragraph gives depth(1) = 2 = the number of cyclic summands, and the Check "Concavity in the classical model" (0, 2, 3, 4, 4) agrees. The hypothesis is now the one of the unit §3.68 and of the contract paragraph.
- **Pass a, F01 (P2), unsigned citations of the three HyperfiniteLengthCategories roadmaps: not repaired, settled.** The repair answered that the three suppliers have no pull request and that the signed form cannot resolve. I checked the premise at this head: no roadmap of those three names is on main or among the open roadmap pull requests; the board holds an accepted design for each and nothing else; all three stand before this roadmap in the merge order. The dependency check sees no problem (output below). The reason holds, so the finding is not raised again. The sentence of the Conventions that announces the form (line 31, "written without the section sign, one id per item and the name repeated before each id") stays true of the text.
- **Pass a, C01 and pass b, C02, the form of the citation of §3.68 on the Needs line of 2.9: disputed, settled.** The line (338) keeps "ClassicalArithmeticCompletion Layer 3 (its section on torsion lengths and modules of type (B^m) over a principal ideal domain)". I tested the repair's reason: on a copy in which that line reads "ClassicalArithmeticCompletion §§3.4, 3.41 and 3.68" and nothing else changes, the section check reports `UNRESOLVED: … README.md:338: ClassicalArithmeticCompletion §3.68: not in the README`. The reason is right while the unit is not yet in the supplier.
- **Pass a, C02, three Needs lines: repaired.** Line 65 now lists "PressureLawsAndTaggedPackets Conventions" (Arch K), line 170 "§§1.1, 1.2 and 1.4", line 199 "PressureLawsAndTaggedPackets Conventions" (bands), and the Dependencies paragraph of Layer 1 (line 282) follows. The Conventions of PressureLawsAndTaggedPackets at its open head define Arch K under "Embeddings" and a band (a, b) with 0 < a < b under "Bands".
- **Pass a, C03, `[Nonempty α]`: applied by a sentence.** 1.2(c) (line 87) now says "Of these statements only the lower bound by 0 needs α nonempty: for α empty the set is all of ℝ, commonPrice(A) = 0, the condition on b is vacuous, and the termwise laws read 0 ≤ 1, 0 = 0 and 0 ≤ 0." Recomputed: for α empty every r qualifies (b = 1), the set is not bounded below, `sInf` is 0; commonPrice ≥ 0 reads 0 ≥ 0; the three laws read 0 ≤ 0 + 0 + 1, 0 = 0, 0 ≤ 0 + 0. True.
- **Pass b, C01, the Nakayama Check of 2.9: repaired.** The Check (line 349) now uses M = ℤ/q over ℤ with ρ_t = p^t, q ≠ p: length 1, pM = M ≠ 0, no B with p^B M = 0, and depth_M(1) = ℓ(M/pM) = 0 against one cyclic summand. All four values recomputed with p = 2, q = 3.
- **Pass a, N01, one library name: repaired.** The docstring of `rowSumSize` cites `Matrix.linfty_opNorm_def`, as 1.20 and the Mathlib contract do.
- **Pass a's question on 4.14(c)** was not answered by the repair; I could settle it against the two suppliers and it is C01 below.

## C01 — The parenthesis in 4.14(c) says a comparison of gaps "needs no flow law", two lines after 4.14(a) says that ent is defined for a flow that satisfies the flow laws

A reader cannot tell whether gap_m is meant to exist for a flow without the laws. 4.14(a) (line 497) says that rank and ent "are those of PressureLawsAndTaggedPacketsPartV §1.2, which defines them, and proves every law of them used below, for a flow that satisfies the flow laws"; that section indeed opens "Let F satisfy the flow laws" and asserts under them that rank does not depend on the representative of a deck. Clause (c) opens "Under the flow laws" and then says in parentheses (line 501) that the comparison gap_m(x, y) ≤ gap_m(x, z) "needs no flow law". What is true, and what SimultaneousArithmeticRealizationPartII §1.1(b) supports, is narrower: that section lists "x ≤ y gives ent(x) ≤ ent(y)" and "w + x ≤ w + y" before its words "Under the flow laws", so the proof of the comparison uses none of the laws of rank and ent of PressureLawsAndTaggedPacketsPartV §1.2(b)–(f). The statement itself is not affected: it stands under the opening words of (c).

The parenthesis would say what it means as "(its proof uses no law of rank or ent beyond those that make ent of a deck well defined: only the monotonicity of sums in the preorder of SimultaneousArithmeticRealizationPartII §1.1(b))".

## N01 — Two citations in the route of 1.7 are written "§1.2(d) there" and "§1.2(c) there"

In the routes of 1.7(a) and 1.7(c) (lines 224 and 225) the sections of HyperfiniteLengthCategoriesPartII are cited once with the name and then as "(§1.2(d) there)", "(§1.2(c) there)". This roadmap has a section 1.2 of its own, so the bare sign reads as a citation of clearing prices. Write the name each time, as the rest of the README does.

## N02 — The route of 4.14(d) names the second bullet of PressureLawsAndTaggedPacketsPartV §1.2(c) for an inequality that the third bullet states

Line 510 derives rank_y ≤ rank_x + d(ent(x + y) − ent x) from "§1.2(c), second bullet". The second bullet is the form with a spectator b and a homomorphism φ; the inequality used, rank(x, v, t) ≤ rank(y, v, t) + w·(ent(y + x) − ent(y)), is the first clause of the third bullet ("Hence …"), and the entropy form used a few lines later is its second clause.

## Declarations of Suggested.lean

No `variable`, `include` or `section` block; every binder is in the declaration's own signature. I compared the recorded elaborated type of each declaration with its README statement; I ran no Lean.

| declaration | binders (elaborated) | README | instances and values | result |
| --- | --- | --- | --- | --- |
| `rowSumSize` (def, real body) | K a number field; m, n `Fintype`; value `NNReal` | 1.20 | (1, i) over ℚ(i): 1 + 1 = 2 at both embeddings; column (1; i): max(1, 1) = 1; m empty: supremum over the empty set = 0 | agrees with 1.20 and its two Checks |
| `logHouse` (def) | K a number field | 1.1 | 1/2 ↦ log max(1, 1/2) = 0; 3 ↦ log 3 ≈ 1.0986; 0 ↦ 0 | agrees with the witness "log⁺ clips at 1" |
| `rowHt` (def) | as `rowSumSize` | 1.1 | (1, i): log 2 ≈ 0.6931; no rows: log max(1, 0) = 0 | agrees |
| `Clears` (def) | b : K, A, r : ℝ | 1.2 | b = 2, A = (1/2) over ℚ, r = log 2: 2 ≠ 0, integral, 2·(1/2) = 1 integral, logHouse 2 = log 2 ≤ r, rowHt((1)) = 0 ≤ r: holds; b = 0 fails the first conjunct | agrees; the model without b ≠ 0 would price everything at 0 |
| `commonPrice` (def) | α any type; one shape m × n | 1.2 | α = Unit, A = (1/2): set [log 2, ∞), value log 2; α empty: set ℝ, value 0; α = ℕ, A_n = (1/(n + 1)): set empty, value 0 | agrees with 1.2 and the Check "The empty family" |
| `rowHt_mul_le` | l, m, n `Fintype` | 1.1(b) | A = (1, i), B = (1; 1) over ℚ(i): AB = (1 + i), log √2 ≈ 0.3466 ≤ 0.6931 + 0; A = B = (2) over ℚ: log 4 = log 2 + log 2; m empty: AB = 0, 0 ≤ rowHt A + rowHt B | true as typed |
| `rowHt_add_le` | m, n `Fintype` | 1.1(b) | A = B = (1): log 2 ≈ 0.6931 ≤ 0 + 1 and > 0, so a constant is needed; A = −B: 0 ≤ 1; no rows: 0 ≤ 1 | true as typed |
| `exists_clears_of_commonPrice_lt` | `[Finite α] [Nonempty α]` | 1.2(c) | α = Unit, A = (1/2), r = 0.7: b = 2 clears at log 2 ≤ 0.7; α = ℕ, A_n = (1/(n + 1)): hypothesis 0 < 1 holds, no b: `Finite` is needed and present; α empty: holds vacuously | true as typed |
| `commonPrice_mul_le` | `[Finite α] [Nonempty α]`; shapes l × m, m × n | 1.2(c) | A = B = ((1/2)): log 4 ≈ 1.3863 ≤ 0.6931 + 0.6931, equality; α empty: 0 ≤ 0 | true as typed |

Headline theorems (Summary, lines 9–12): sizes and prices (1.1(b), 1.2(c)), stated in four theorems; free bars (2.9(b), (d)), heights of decks (4.14(e), 4.15(c)), grading on pairs (5.19(b), (d)), each named in the module docstring with the carriers it lacks. Neither pinned library has a length category at a scale, a residue field of a scale, a flow or a deck, so none of the three is statable and none is forced through a stand-in. Padding probe: none of the four theorems follows from one library lemma (each needs the row-sum law at every embedding, the maximum over embeddings and a log⁺ estimate, or a common denominator and an ε-argument); the five definitions are each used by a stated theorem. No `set_option`, no `lemma`, no sorry'd data.

## The adversarial pass

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a), both "exactly when" | r = −1; no rows | rowHt ≥ 0 so both sides false at r = −1; no rows: 0 ≤ r iff r ≥ 0, row condition empty | holds both ways | none |
| 1.1(b), scalar law | x = 2, A = (1); x = 1/2, A = (1) | log 2 = log 2 + 0; 0 ≤ 0 + 0 | holds, sharp | none |
| 1.2(b), sum of cleared matrices | a = b = 2, A = B = (1/2), r = s = log 2 | (ab)(A + B) = (4), rowHt = log 4 ≈ 1.386 ≤ 2 log 2 + 1 ≈ 2.386; logHouse(4) = log 4 ≤ 2 log 2 | holds | none |
| 1.2(c), new sentence on α empty | α = ∅ | set = ℝ, `sInf` = 0; 0 ≥ 0; 0 ≤ 1, 0 = 0, 0 ≤ 0; "bounded below by 0" fails | sentence true | none |
| 1.2, Checks | (1/2), (1/4) over ℚ | b must be divisible by 2, resp. 4: prices log 2 and log 4 = log 2 + log 2 | true, sharp | none |
| 1.3(a), weight(ab) ≤ weight(a)·weight(b) | ab = 0 with a, b ≠ 0; ‖a‖ = ‖b‖ = 1/2 | 0 ≤ 1·1; max(1, 1/4) = 1 ≤ 1 | holds | none |
| 1.3(c), the product identity | expand with a = dA, α = a − e_A, β = dB − e_B | αβ = d²AB − a·e_B − e_A·β and d⌊dAB⌉ = d²AB − d·e_AB, difference d·e_AB − (e_A·β + a·e_B) as written; guards (log d + u + v + 2), (log d + u + v), then + 1 | holds | none |
| 1.3(c), d = 0 and the Check | d = 0; d = 1, A = B = (1/2) | all five matrices 0; 1 − 1 − 1 = −1 of weight 1 ≤ e² | holds | none |
| 1.4(a) | ℚ(i), b = (1, i), x = 1 + i | H = [[1, 1], [1, −1]], H′ = H/2, H′H = 1; Hc = (2, 0); \|σx\|² = (2² + 0²)/2 = 2; bound from \|σx\| ≤ √2: \|c_τ\| = 1 ≤ 2·1·2√2 | holds | none |
| 1.4, scaleCost and the cost of the library's kit | ℚ, ℚ(i); s = scaleCost ≥ 2 | 2; 2 + log 2 + (log 4)/2 ≈ 3.386; 10(1 + log n)² + R ≤ 10s² + s²/2 ≤ 11s²; 11s² ≤ s⁶ since s⁴ ≥ 16 | arithmetic holds | none |
| 1.5(b) | p = 2 | 1/2 ≤ 0.6931 ≤ 2 | holds | none |
| 1.6(b), (c) | a = 1, b = 2, t = 1; cell (1, 3/2) | ℓ = μ = 0.6931, ν = 0.5, 0.3466 ≤ 0.5 ≤ 0.6931; self = 0.5·log 2.885 ≈ 0.5298 ∈ [0.25, 2]; μ_s = log 1.5 ≈ 0.4055, ν_s = 1/3: 0.3333 ≤ 0.4055 ≤ 0.5; t(r − l) = 0.5 ≤ 1.5·0.4055 = 0.608; 1·0.4055 ≤ 0.5 | holds | none |
| 1.7(a), (c) | r ≤ u; the roof (h, r, bar, primes, primes) | bar moderate at r, hence at u, against 1 ≺_v(u) bar (which is "bar ≼_v(u) 1 fails"); ⊥ < u < r gives ⊥ < r; pays = primes ⊆ primes | holds; agrees with Settings, r_small, g_small, roof, n_pos, lge of the library file | none |
| 1.20 | (1, i), its transpose, identity on ∅ | 2, 1, 0 | Checks true | none |
| 1.21 | ℚ(i), ω = (1, i), a = i | Ω = [[1, i], [1, −i]], Ω·Ω⁻¹ computed entrywise = 1 for Ω⁻¹ = [[1/2, 1/2], [−i/2, i/2]]; norms 2 and 1; R(i) = [[0, −1], [1, 0]], entries ≤ 1·2·1 = 2 | holds | none |
| 2.8(c), (d) | ℤ/p³, ρ_1 = p; linear f | Ker_1 of length 1, Im_1 of length 2, 1 + 2 = 3; f⁻¹(U + f(V)) = f⁻¹(U) + V; dim f⁻¹U = dim ker + dim(Im ∩ U) = dim X − leak(Im, U); leak(f⁻¹U, f⁻¹V) = leak(Im ∩ U, V) ≤ leak(U, V) | holds | none |
| 2.9(a) | t ≤ 0, t ≥ B; (ℤ/p³)² | U ⊓ Ker_t = 0 = ρ_(B−t)U (dimension (B − (B − t))⁺m = 0); = U for t ≥ B; depth(1) = 2 = min(1, 3)·2; ρ_s(ρ_t U): (B − s⁺ − t⁺)⁺m on both sides | holds | none |
| 2.9(b), concavity | ℤ/p ⊕ ℤ/p³; the minimum argument | depth 0, 2, 3, 4, 4; φ(2y − a) + φ(a) ≤ 2φ(y), φ(a) = 0, φ(y) minimal: φ(y) ≤ 2φ(y) | holds; no archimedean step | none |
| 2.9(c) | B ≤ s; 0 < s < B; M = ℤ/3, p = 2 | U ≤ ρ_s U ≤ ρ_B U = 0; s·dim U ≤ B·0; 2M = M ≠ 0 with no B | holds; hypothesis needed | none |
| 2.9(d), one time | algebra at (t, s, B); ℤ/p ⊕ ℤ/p⁵, B = 3, m = 2, s = 1 | (B − t)sm − (s − t)Bm = t(B − s)m; ℓ = 6, ℓ(pM) = 4 ≥ 4, p³M ≠ 0 | holds; ρ_B(U) = 0 needed | none |
| 2.9, classical half (repaired) | ℤ/p ⊕ ℤ/p³; ℤ/p ⊕ ℤ/q | increments 2, 1, 1, 0 = numbers of summands of order ≥ p^t; second module now excluded (depth(1) = 1 against 2 summands) | true under the new hypothesis | none |
| 2.10(c) | U = ℤ/p², f = p, B = 1; (ℤ/p²)² → ℤ/p² | kernel and image free (1, 1), U not free (1, 2): ρ_B(U) = 0 is needed in the first clause; (2, 2), kernel (2, 1), image (2, 1) | holds | none |
| 2.10(e), (f) | B = 0; 0 ≤ r ≤ t | Free(U, 0, m) iff dim U = 0; ρ_r U ⊓ ker f = ρ_r U ⊓ ρ_t U = ρ_t U, dim ρ_r(fU) = (B − r)m − (B − t)m = (t − r)m | holds | none |
| 3.11(a), (c), (d) | k², p first projection, U = k(1, 1); k³ with thresholds 1, 2, 3; max for min | 1 + 1 − 1 = 1 = leak(pU, U); slice(1, 2) = diag(0, 1, 0), rank 2 − 1; (1, 0, 0) and (0, 1, 1) orthogonal with sum 1; max forces id = P(a)P(b) = 0 | holds; wrong convention excluded | none |
| 3.12(a), (c) | g > G; the slot ((1, 2), 1), k = 1 | tiny at G in R_G forces 0; dim X = res(log 2) ≈ 0.6931; leak(V, U) = (dim V − dim U) + leak(U, V) | holds | none |
| 3.13(c) | zero arrow, w = dim | 0 < dim U and no g with g ∘ 0 = id | Check true | none |
| 4.14(b), triangular inequality | Shannon model, K, X independent | H(K + X) ≥ H(fX) + H(K \| fK) = H(fX) + H(K) − H(fK) | consistent with the supplier's last form | none |
| 4.14(c), last inequality | reduction | ent x + ent(z + m·y) ≤ ent(x + m·y) + ent(z + flip x): the supplier's second form at (flip x, z, m·y) | holds given the supplier | none |
| 4.14(d), both | algebra | d·ent map(x) − rank_x ≤ d·ent map(y) − rank_y + d·gap_1(x, y); 2[ent(k + m·l) + ent(fx + m·fy)] ≤ 2 ent(x + 2m·y) + 2δ(x), minus ent x and ent y | holds given the supplier | none |
| 4.14, Checks | point decks; gap_0 | 0, 0, 0; ent x − ent y = −log 2 | true | none |
| 4.15(b), (c) | S = 0; x = k = point(a); the four bounds summed | 0; 0 ≤ 0; ht k′ + ht y/#I + rebate + (S + mass)·gap_2m(x, p̄) + 2Sδ(x) ≤ ht d_p + ε + … | holds | none |
| 4.16, Check | point(5), support {0, 1} | ≤ holds, support fails | true | none |
| 5.17, trivial gauge and D = 0 | labels = ∅, ρ = id | pull(U, t, V) = U ⊓ V of dimension dim U − leak(U, V); rank–nullity with an empty sum; free bar of length 0 has dimension 0 | Checks true | none |
| 5.18(b) | p ∈ labels | dim red U − dim red(U ⊓ V) = D·leak(U, V) | holds | none |
| 5.19(b), (c) | g = f∘fst + snd; f = id | D(leak(fU, V) + dim V) − leak(f red U, red V) − D·dim V; dim(f red U ⊔ red V) = D·leak(fU, V) + D·dim V = D·dim(fU ⊔ V) when the term is 0 | holds | none |
| 5.19(d) | w = dim; w = dim² on two lines of a plane | modular equality; 0 + 4 > 1 + 1, and dim² fails the product axiom (4 > 2) | the supplier's weight has exactly these three axioms | none |
| ClassicalArithmeticCompletion §3.68 (i)–(iv) | ℤ/p ⊕ ℤ/p³; (iii) at B = 5, s = 2, m = 1 and at s = 1; B = 0 or m = 0; (iv) at B = 1, f = p on ℤ/p² | 0, 2, 3, 4, 4; (B − 1)sm − (s − 1)Bm = 8 − 5 = 3 = (B − s)m, at s = 1 the bound d(1) ≤ m is the hypothesis; type (0^m) and (B^0) are M = 0, d ≡ 0; kernel and image of type (1¹), M of type (2) | holds | none |

Checks tested: the 56 Checks of 1.1–5.19, the seven witnesses of the Conventions and the four Checks of the unit, each recomputed; all true, none vacuous.

## Supplier citations of the Needs lines

HyperfiniteLengthCategories and its Parts II and III were read in their accepted designs on the board; PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartV and SimultaneousArithmeticRealizationPartII at the heads of the open pull requests that add them; ClassicalArithmeticCompletion on main.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets Conventions | yes | yes | open head; Arch K, R_K, the Hartley coordinate and bands with 0 < a < b |
| 1.4 | PressureLawsAndTaggedPackets §1.10 | yes | yes | open head; the Hartley coordinates identify K ⊗ ℝ with ℝ^(Arch K) |
| 1.5 | HyperfiniteLengthCategories 2.4 | yes | yes | accepted design on the board; germs and internal types |
| 1.5 | HyperfiniteLengthCategories 2.5 | yes | yes | accepted design on the board; transfer of propositions at a stage |
| 1.5 | HyperfiniteLengthCategories 3.6 | yes | yes | accepted design on the board; internal maps, finiteness, internal cardinality |
| 1.5 | HyperfiniteLengthCategories 3.7 | yes | yes | accepted design on the board; 3.7(a) arithmetic, 3.7(c) the ★ of log and of the ceiling |
| 1.6 | PressureLawsAndTaggedPackets Conventions | yes | yes | open head; Arch K, R_K, the Hartley coordinate and bands with 0 < a < b |
| 1.6 | HyperfiniteLengthCategories 2.4 | yes | yes | accepted design on the board; germs and internal types |
| 1.6 | HyperfiniteLengthCategories 2.5 | yes | yes | accepted design on the board; transfer of propositions at a stage |
| 1.6 | HyperfiniteLengthCategories 3.6 | yes | yes | accepted design on the board; internal maps, finiteness, internal cardinality |
| 1.6 | HyperfiniteLengthCategories 3.7 | yes | yes | accepted design on the board; 3.7(a) arithmetic, 3.7(c) the ★ of log and of the ceiling |
| 1.6 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | accepted design on the board; (b) v(⊥) = 2, (c) linear order of scales, (d) moderate passes up, tiny passes down |
| 1.7 | HyperfiniteLengthCategories 2.5 | yes | yes | accepted design on the board; transfer of propositions at a stage |
| 1.7 | HyperfiniteLengthCategories 3.6 | yes | yes | accepted design on the board; internal maps, finiteness, internal cardinality |
| 1.7 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes | accepted design on the board; 1.1(b): x ≺_g y gives \|x\| < \|y\| |
| 1.7 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | accepted design on the board; (b) v(⊥) = 2, (c) linear order of scales, (d) moderate passes up, tiny passes down |
| 1.7 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | accepted design on the board; (a) light sets and their subsets, (b) residue sums, f(i) ≤ Σ f for f ≥ 0 |
| 2.8 | HyperfiniteLengthCategoriesPartIII 2.4 | yes | yes | accepted design on the board; pins, zones, action of arrows |
| 2.8 | HyperfiniteLengthCategoriesPartIII 2.6 | yes | yes | accepted design on the board; zone lattice with least element |
| 2.8 | HyperfiniteLengthCategoriesPartIII 2.7 | yes | yes | accepted design on the board; (c) rank–nullity and products, (d) D(U, V) = dim(U ⊔ V) − dim V, (e) dim where |
| 2.8 | HyperfiniteLengthCategoriesPartIII 2.8 | yes | yes | accepted design on the board; (a) monotonicity and dim U ≤ dim V + D(U, V), (b) the triangle laws |
| 2.8 | HyperfiniteLengthCategoriesPartIII 3.9 | yes | yes | accepted design on the board; (c): U ≤ V and dim V ≤ dim U give U = V |
| 2.8 | HyperfiniteLengthCategoriesPartIII 3.10 | yes | yes | accepted design on the board; descending arrows, (b) products and their dimension |
| 2.8 | HyperfiniteLengthCategoriesPartIII 3.12 | yes | yes | accepted design on the board; (a) maps equal when equal on elements, (b) image and preimage, (c) rank–nullity, (d) D(f(U), V) = D(U, f⁻¹V) |
| 2.8 | HyperfiniteLengthCategoriesPartIII 3.14 | yes | yes | accepted design on the board; (a) zones and subobjects as objects, quotients, (b) leakage of images and preimages |
| 2.9 | HyperfiniteLengthCategoriesPartII 3.9 | yes | yes | accepted design on the board; 3.9(c): a legal map attains its maximum on [a, b] |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.9 | yes | yes | accepted design on the board; (c): U ≤ V and dim V ≤ dim U give U = V |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.12 | yes | yes | accepted design on the board; (a) maps equal when equal on elements, (b) image and preimage, (c) rank–nullity, (d) D(f(U), V) = D(U, f⁻¹V) |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.14 | yes | yes | accepted design on the board; (a) zones and subobjects as objects, quotients, (b) leakage of images and preimages |
| 2.9 | ClassicalArithmeticCompletion §3.4 | yes | yes | main; the count of π^(i−1)T/π^iT is in its source note and route |
| 2.9 | ClassicalArithmeticCompletion §3.41 | yes | yes | main; invariant-factor form for finitely generated modules |
| 2.9 | ClassicalArithmeticCompletion Layer 3 (its section on torsion lengths and modules of type (B^m)) | yes: the unit the package adds, id 3.68 | yes | Layer 3 on main ends at §3.67; the unit states (i)–(iv) for every principal ideal domain |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.12 | yes | yes | accepted design on the board; (a) maps equal when equal on elements, (b) image and preimage, (c) rank–nullity, (d) D(f(U), V) = D(U, f⁻¹V) |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.13 | yes | yes | accepted design on the board; (a) injective maps, (c) the endomorphisms form a ring |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.14 | yes | yes | accepted design on the board; (a) zones and subobjects as objects, quotients, (b) leakage of images and preimages |
| 3.11 | HyperfiniteLengthCategoriesPartIII 3.9 | yes | yes | accepted design on the board; (c): U ≤ V and dim V ≤ dim U give U = V |
| 3.11 | HyperfiniteLengthCategoriesPartIII 3.12 | yes | yes | accepted design on the board; (a) maps equal when equal on elements, (b) image and preimage, (c) rank–nullity, (d) D(f(U), V) = D(U, f⁻¹V) |
| 3.11 | HyperfiniteLengthCategoriesPartIII 3.13 | yes | yes | accepted design on the board; (a) injective maps, (c) the endomorphisms form a ring |
| 3.12 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes | accepted design on the board; 1.1(b): x ≺_g y gives \|x\| < \|y\| |
| 3.12 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | accepted design on the board; (b) v(⊥) = 2, (c) linear order of scales, (d) moderate passes up, tiny passes down |
| 3.12 | HyperfiniteLengthCategoriesPartII 2.6 | yes | yes | accepted design on the board; 2.6(a): distinct elements of R_G differ by a non-tiny amount; res is total |
| 3.12 | HyperfiniteLengthCategoriesPartIII 1.1 | yes | yes | accepted design on the board; precisions (s.q ≤ G, unit), vanishing at a precision |
| 3.12 | HyperfiniteLengthCategoriesPartIII 2.8 | yes | yes | accepted design on the board; (a) monotonicity and dim U ≤ dim V + D(U, V), (b) the triangle laws |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.10 | yes | yes | accepted design on the board; descending arrows, (b) products and their dimension |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.12 | yes | yes | accepted design on the board; (a) maps equal when equal on elements, (b) image and preimage, (c) rank–nullity, (d) D(f(U), V) = D(U, f⁻¹V) |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.14 | yes | yes | accepted design on the board; (a) zones and subobjects as objects, quotients, (b) leakage of images and preimages |
| 3.13 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | accepted design on the board; (a) light sets and their subsets, (b) residue sums, f(i) ≤ Σ f for f ≥ 0 |
| 3.13 | HyperfiniteLengthCategoriesPartIII 2.6 | yes | yes | accepted design on the board; zone lattice with least element |
| 3.13 | HyperfiniteLengthCategoriesPartIII 2.7 | yes | yes | accepted design on the board; (c) rank–nullity and products, (d) D(U, V) = dim(U ⊔ V) − dim V, (e) dim where |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.9 | yes | yes | accepted design on the board; (c): U ≤ V and dim V ≤ dim U give U = V |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.10 | yes | yes | accepted design on the board; descending arrows, (b) products and their dimension |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.12 | yes | yes | accepted design on the board; (a) maps equal when equal on elements, (b) image and preimage, (c) rank–nullity, (d) D(f(U), V) = D(U, f⁻¹V) |
| 3.13 | HyperfiniteLengthCategoriesPartIII 4.15 | yes | yes | accepted design on the board; products over a G-small index, (c) block formulas for maps |
| 3.13 | HyperfiniteLengthCategoriesPartIII 4.17 | yes | yes | accepted design on the board; the three axioms of a weight (product axiom as ≤), (a) equality on products, (c) dim is a weight |
| 4.14 | PressureLawsAndTaggedPackets §1.7 | yes | yes | open head; flows, contexts, Dom, requests and their rebates |
| 4.14 | PressureLawsAndTaggedPackets §1.8 | yes | yes | open head; Q(v, 0, exact read at depth d) ≤ d·ent(f) for d ≥ 0 |
| 4.14 | PressureLawsAndTaggedPacketsPartV §1.1 | yes | yes | open head; decks and their operations |
| 4.14 | PressureLawsAndTaggedPacketsPartV §1.2 | yes | yes | open head; opens "Let F satisfy the flow laws"; (c) data processing and its entropy form, (d), (e) in three forms, (f) |
| 4.14 | SimultaneousArithmeticRealizationPartII §1.1 | yes | yes | open head; (a) budgets, (b) preorder, (c) packets, (d) good flows, (e) packing |
| 4.14 | SimultaneousArithmeticRealizationPartII §1.2 | yes | yes | open head; (d) blocks and rows |
| 4.15 | SimultaneousArithmeticRealizationPartII §1.1 | yes | yes | open head; (a) budgets, (b) preorder, (c) packets, (d) good flows, (e) packing |
| 4.15 | SimultaneousArithmeticRealizationPartII §1.2 | yes | yes | open head; (d) blocks and rows |
| 4.16 | PressureLawsAndTaggedPackets §1.7 | yes | yes | open head; flows, contexts, Dom, requests and their rebates |
| 4.16 | PressureLawsAndTaggedPacketsPartV §1.1 | yes | yes | open head; decks and their operations |
| 4.16 | SimultaneousArithmeticRealizationPartII §1.1 | yes | yes | open head; (a) budgets, (b) preorder, (c) packets, (d) good flows, (e) packing |
| 5.17 | HyperfiniteLengthCategoriesPartII 2.6 | yes | yes | accepted design on the board; 2.6(a): distinct elements of R_G differ by a non-tiny amount; res is total |
| 5.17 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | accepted design on the board; (a) light sets and their subsets, (b) residue sums, f(i) ≤ Σ f for f ≥ 0 |
| 5.17 | HyperfiniteLengthCategoriesPartIII 2.4 | yes | yes | accepted design on the board; pins, zones, action of arrows |
| 5.17 | HyperfiniteLengthCategoriesPartIII 3.14 | yes | yes | accepted design on the board; (a) zones and subobjects as objects, quotients, (b) leakage of images and preimages |
| 5.17 | HyperfiniteLengthCategoriesPartIII 4.17 | yes | yes | accepted design on the board; the three axioms of a weight (product axiom as ≤), (a) equality on products, (c) dim is a weight |
| 5.18 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | accepted design on the board; (a) light sets and their subsets, (b) residue sums, f(i) ≤ Σ f for f ≥ 0 |
| 5.18 | HyperfiniteLengthCategoriesPartIII 2.6 | yes | yes | accepted design on the board; zone lattice with least element |
| 5.18 | HyperfiniteLengthCategoriesPartIII 2.7 | yes | yes | accepted design on the board; (c) rank–nullity and products, (d) D(U, V) = dim(U ⊔ V) − dim V, (e) dim where |
| 5.18 | HyperfiniteLengthCategoriesPartIII 2.8 | yes | yes | accepted design on the board; (a) monotonicity and dim U ≤ dim V + D(U, V), (b) the triangle laws |
| 5.18 | HyperfiniteLengthCategoriesPartIII 4.15 | yes | yes | accepted design on the board; products over a G-small index, (c) block formulas for maps |
| 5.18 | HyperfiniteLengthCategoriesPartIII 4.17 | yes | yes | accepted design on the board; the three axioms of a weight (product axiom as ≤), (a) equality on products, (c) dim is a weight |
| 5.19 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | accepted design on the board; (a) light sets and their subsets, (b) residue sums, f(i) ≤ Σ f for f ≥ 0 |
| 5.19 | HyperfiniteLengthCategoriesPartIII 2.7 | yes | yes | accepted design on the board; (c) rank–nullity and products, (d) D(U, V) = dim(U ⊔ V) − dim V, (e) dim where |
| 5.19 | HyperfiniteLengthCategoriesPartIII 4.17 | yes | yes | accepted design on the board; the three axioms of a weight (product axiom as ≤), (a) equality on products, (c) dim is a weight |

The citations by section sign in the routes, the Conventions and the contracts were read against the same sections. The clause-level uses I checked afresh: the three forms of PressureLawsAndTaggedPacketsPartV §1.2(e) against 4.14(b) and (c); the data-processing clauses of its §1.2(c) against 4.14(d) (N02); the clauses fresh, pack and grade of SimultaneousArithmeticRealizationPartII §1.1(d) and the packing of its §1.1(e) against 4.14(e) and 4.15(c); the definition of a weight in HyperfiniteLengthCategoriesPartIII §4.17 (the product axiom is an inequality, equality is its (a)) against 5.19(d) and its Check; the notation 1 ≺ x without a subscript in HyperfiniteLengthCategoriesPartII §1.2(a) against "1 ≺ v(r)" in 1.7(a).

## The supplier addition (ClassicalArithmeticCompletion §3.68)

Reviewed as part of the package; the unit is unchanged since round 1. On main the supplier's Layer 3 ends with the heading of §3.67 followed by the layer's Examples, and no line of that README carries the id 3.68; the unit has the form of §3.67 (statement, a line of hypotheses, the source in parentheses with a remark, "To prove this", Checks, a Needs line with links to the supplier's own headings). The two anchors it links (§3.4 and §3.41) are the anchors of those headings as they stand, and the anchor of the Conrad entry is the one §3.4 already uses. It carries no record line and no gap, cites Con25PID only at locators the two READMEs give, and is stated for every principal ideal domain and prime element. (i)–(iv) and its four Checks were recomputed (last row of the adversarial table; the boundary types (0^m) and (B^0) are both M = 0 and satisfy (iii)). `Module.Baer.injective` and `Module.free_of_flat_of_isLocalRing` (which asks `Module.Finite` and `Flat`, both available for a finitely generated projective module) and `TauCeti.length_quotSMulTop_eq_length_torsionBy` (for a module of finite length) exist at the pins. The supplier's `Suggested.lean` states headline theorems of its layers and no signature for §§3.4, 3.41 or 3.67, so the unit owes no declaration. The package adds no list line to the supplier.

## Checks run

Dependency check:

    depcheck: 140 roadmaps, 694 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); SimultaneousArithmeticRealizationPartII (#8905 at 31ebd7a)
    sections: 0 finding(s) against b6a30aec110e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

As in round 1, this result does not cover the citations of HyperfiniteLengthCategories and its Parts II and III, which no tool can resolve while those roadmaps are designs on the board.

## Verified sound

- Declarations read: 9 of 9 in `Suggested.lean` (5 definitions with real bodies, 4 theorems with `sorry`), each against its README statement and its elaborated type; all true as typed; no padding; the three headlines that are not statable are named in the module docstring with what each lacks.
- Targets read: all 21 sections of the README (1.1–1.7, 1.20, 1.21, 2.8–2.10, 3.11–3.13, 4.14–4.16, 5.17–5.19), every clause and every route, and the unit; no false statement found, in the results or beside them.
- Checks tested: 67 (56 Checks, 7 witnesses of the Conventions, 4 Checks of the unit), all true.
- Locators verified: 23. OAI26TSF, each found at the printed page the README gives: §7.5.5 and Definition 7.52 (p. 160), §10.2.1 (p. 277), Definition 10.13 with the requirements after it (p. 279), Definitions 10.19 (p. 282) and 10.20 (p. 283), 16.1.2 and Definitions 16.1 and 16.2 (p. 437, the latter running on to p. 438), Definition 16.3 (p. 438), Definition 16.4 (p. 439), Definition 16.8 (p. 440), Definition 16.9 (p. 441), Definition 16.11 (p. 442), Definition 16.14 (p. 447). OAI26BSD: §3.4.1, Definitions 3.28 and 3.29 (pp. 50–51), 3.30 (p. 51), 3.31 (p. 52), 3.81 (p. 104). Con25PID: Theorem 5.7 with its proof (p. 16), Example 5.32 (p. 23). Read in full this round and set beside the README's comparison sentences: 16.1.2, Definitions 16.2 and 16.3, Definition 10.13 with the two height requirements, Definitions 3.29 and 3.30 of OAI26BSD, and both passages of Con25PID; each comparison says what the passage says (the cost with the factor 1/n, K standard against internal, the prime menus, the cap in [.54, .58], nt integral, the bound Ctν log(2/λ), the two height requirements, the count of π^(i−1)T/π^iT, the number of prime-power cyclic summands). OAI26lib: Square/Station.lean, where all 19 declaration names the README lists for it in 1.5 and 1.7 occur and the fields of Ambient, Settings and Fits agree with 1.7(b)–(d).
- Pinned declarations opened: 27 of Mathlib and 4 of Tau Ceti, all present under the names given and with the content the README states (`NumberField.house` is the norm of the canonical embedding; `Real.sInf_of_not_bddBelow`; `round_two_inv` = 1 and `round_neg_two_inv` = 0; `abs_sub_round`; `round_eq_zero_iff` with the interval [−1/2, 1/2); `Matrix.linfty_opNorm_def`, `Matrix.linfty_opNNNorm_mul`, `Matrix.linfty_opNorm_mulVec`; `IsLocalization.exist_integer_multiples_of_finite`; `NumberField.Embeddings.card`; `Algebra.leftMulMatrix_eq_repr_mul`, `Algebra.leftMulMatrix_injective`; `NumberField.house.basis_repr_norm_le_const_mul_house`, for Mathlib's reindexed integral basis; `NumberField.inverse_basisMatrix_mulVec_eq_repr`; `Real.log_le_sub_one_of_pos`, `Real.one_sub_inv_le_log_of_pos`, `Real.log_le_self`, `Real.log_two_gt_d9`; `IsIdempotentElem.one_sub`, `CompleteOrthogonalIdempotents`; `Submodule.gc_map_comap`; `TauCeti.house`, `TauCeti.house_eq_numberField_house`, `Matrix.mulHeight` of Tau Ceti, an entry height over all places). No declaration of the pinned libraries states the row height, a clearing price or their laws.
- Sibling citations checked: the 79 items of the Needs lines (table above), all found and all stating what is used; the compared-only sections (GraphConnectivityAndFlows §4.1, which defines submodularity on a lattice; UnboundedOperators §1.5; SlopesOfHermitianVectorBundles §§1.4 and 1.5) and the homonyms and neighbours I opened (PressureLawsAndTaggedPackets §2.12, PressureLawsAndTaggedPacketsPartIII §§3.7 and 3.8, PressureLawsAndTaggedPacketsPartIV §2.2, PressureLawsAndTaggedPacketsPartX for its gauge, ActivationOfProjectedProducts §4.10, SimultaneousArithmeticRealizationPartIV §2.4) exist with the subjects the README gives them.
- Ownership: the closest open roadmaps are the family's own later part and its suppliers, which cite this roadmap for its objects or supply it; RestrictionSpacesOfStationsPartIII cites sections that exist here (1.5, 1.6(a), 1.7(c), 5.19(a) and (c)). No other pull request changes this roadmap, adds the id 3.68 to the supplier, or drops an id cited here.
- Policy: the pull request changes only the package folder (README, `Suggested.lean`, the additions record and its one unit, the metadata, two reports); no pull-request number, process narrative, machine path, line number of a source or of a library file, `set_option` or `lemma` in the README, the Lean file or the unit; every section has a Needs line, a status and locators; the Dependencies paragraphs agree with the Needs lines.
- Merge order: every roadmap on a Needs line is on main or earlier in the order; none is on the list of roadmaps not to be cited.
- Filed text: 25 sections compared; departures: none. (The sections are: Scope, the statuses, Owned elsewhere, Notation, §§1–19 with the three additions written inside §§1, 4 and 9, Why it matters, Known sources; board issue 41560.) The additions of §§1 and 4 are stated here as 1.20 and 1.21, each with a sentence on where it belongs; the addition of §9 is the unit §3.68, placed at the end of the supplier's Layer 3; the filed citations "PL §2" and "PL §3" follow that text to PressureLawsAndTaggedPackets §§1.7, 1.8, its Conventions and §1.10; the filed common denominator of §2 is carried as the Mathlib lemma the filed text itself names; 4.14(c)–(d) carry the earlier correction (their "Under the flow laws"), which C01 does not reopen; the classical half of 2.9 is back at the filed hypothesis.

Source independence: 9 passages compared with 4 sources, none shared (longest common run 8 words, on the radial partition in 3.11); largest share OAI26lib, 19 of 40 section-level source citations; contents compared with OAI26lib only through the file paths the README gives (one file readable): 21 sections from seven folders, the layers as the filed text prescribes and the order forced by the Needs lines of Layers 3 and 5.

Research link: The README's Summary and OAI26TSF §16.1 with OAI26BSD §3.4.1 place this vocabulary under one step of the machine-written formal proofs (OpenAI, 2026) on zeros of elliptic L-functions, rank against order of vanishing, and finiteness of Tate–Shafarevich groups; it rests on the README and on those passages, read this round.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance for the OpenAI collection, whose Lean library and two unrefereed 2026 preprints carry every headline here. Field: mathematics (number fields, modular lattices with a dimension). No cited author matches the pull request's author.

## Not verifiable

- OAI26lib beyond Square/Station.lean: the other files are not among the texts I could read, so the declaration lists of 18 Locators lines, the status "proved in the collection's Lean development" for those sections, and the statement in 1.4 that the library proves Calibrates with d = 6 through a kit of cost 10(1 + log n_K)² + R_K were not opened. The statuses stay as filed; the arithmetic of the bound was checked.
- Whether the library defines the entropy of a deck for a flow without the flow laws (C01): Flow/Rebate.lean and the files of the two suppliers were not readable; the remark rests on the two roadmaps' texts.
- The three HyperfiniteLengthCategories roadmaps were read as accepted designs on the board and may change before they are pull requests.
- The Downstream consumers paragraph: the roadmaps it names outside this family (GlobalAndLocalRegisters, InterpolationAtRetainedPlaces, VerticalFluxReduction, RestrictionToSynchronizedIntervals, InternalWeakCurves and their parts) are targets on the board with no README yet, so what they use could not be compared; the three results of the Summary exist (one on main, two in the merge order).
- Elaboration: I ran no Lean; the binder comparison rests on the recorded elaborated signatures of the nine declarations and on the repair's report of an elaboration without errors.

## Source issues

- none

## For the human reviewers

- **Suppliers not yet in the repository.** HyperfiniteLengthCategories and its Parts II and III are accepted designs on the board with no pull request; Layers 1, 2, 3 and 5 cite 62 of their sections, which no tool resolves until they exist there (README line 31).
- **Where 1.20 and 1.21 belong.** The filed text (§§1 and 4, board issue 41560) places them in LinearFormsInLogarithms §3.2, which this board does not cite as a supplier; the README states them here and names that roadmap in words only (lines 247, 269, 691).
- **Licence and reuse.** The sources are the openai/math repository (Apache-2.0 per `sources.toml`; machine-written, unrefereed). `rowHt` and `commonPrice` in `Suggested.lean` bear the library's names (Square/RowHt.lean, Square/RowPrice.lean per the Locators); those files could not be opened to compare statements.
- **Not tested.** OAI26lib has the largest share of the locators and only Square/Station.lean of it was readable: wording and arrangement were not compared with its other files.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "aa6fb4028bafdd084d219f7aca710d1121a9ac05", "job": "RT-RestrictionSpacesOfStations~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x66"} -->
