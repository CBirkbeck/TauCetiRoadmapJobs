<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45706#issuecomment-8078791670 -->
Red team round 1 pass b (claude) of ad1d2bc

Verdict: needs_changes

**Source independence:** 9 passages compared with 4 sources (OAI26TSF 16.1.2 and Definitions 16.2, 16.3, the requirements after Definition 10.13, §7.5.5; OAI26BSD Definitions 3.29, 3.30; Con25PID Theorem 5.7's proof and Example 5.32; OAI26lib Square/Station.lean), none shared beyond standard terms of two or three words; largest share OAI26lib, 21 of 43 locator lines; contents compared with OAI26lib only through the file paths the README gives, since the library's tree is not among the texts I could read: the 19 sections §§1–19 correspond to one to three files each and the five layers to its folders (Square and Glaze, HX, Lens, Flow, QBar), a division the filed text prescribes and the family cites by number.

**Research link:** The README's Summary and the two manuscripts place this vocabulary under one step of the machine-written formal proofs (OpenAI, 2026) of the zeros of elliptic L-functions on the central line, rank equal to the order of vanishing, and finiteness of Tate–Shafarevich groups; the notions restate OAI26TSF §§7.5.5, 10.2.1, 16.1 and OAI26BSD §3.4.1. Rests on the README and on those passages.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headline targets and central notions are those of the OpenAI mathematics collection's Lean library (openai/math, lean/OAI), unrefereed; the decision meets the tests of published mathematics, personal mathematics, and importance and fit. The field is mathematics (number theory, length categories). No cited author matches the pull request's author. The classical sections 1.20, 1.21 and §3.68 are textbook facts.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The classical comparison of 2.9 says that depth_M(1) is the number of cyclic summands of every module of finite length; that holds only when M is killed by a power of π

   A reader who takes the classical half of 2.9 as the dictionary between free bars and modules over a principal ideal domain is told something false about the first increment of the depth, and the citation of Con25PID Example 5.32 does not support it at that generality.

   In the paragraph "The classical half" of 2.9 (README line 340) the module is "a module of finite length over a principal ideal domain R with prime π", and the paragraph ends: the first increment, depth_M(1), is the number of cyclic summands, an invariant of M by Con25PID Example 5.32. Take R = ℤ, π = p and M = ℤ/p ⊕ ℤ/q for a prime q ≠ p. M has finite length 2. Multiplication by p is bijective on ℤ/q, so pM = 0 ⊕ ℤ/q and depth_M(1) = ℓ(M) − ℓ(pM) = 2 − 1 = 1. The invariant of Example 5.32 (Con25PID line 1427 to 1440, printed p. 23) is the number of terms of a decomposition into cyclic modules with prime-power annihilators, summed over all primes: here 2. So depth_M(1) = 1 ≠ 2. The same module shows that "the increments of depth_M are the numbers of cyclic summands of order at least π^t" must be read for the π-primary summands only. The supplier addition has the hypothesis right: ClassicalArithmeticCompletion §3.68 assumes M finitely generated and killed by a power of π, and its source note says "for M killed by a power of π it is λ′_1 = d_M(1)"; so does the contract paragraph under "From TauCetiRoadmap.ClassicalArithmeticCompletion". Only the sentence in 2.9 dropped it.

   The smallest repair: in that paragraph replace "a module of finite length over a principal ideal domain R with prime π" by "a finitely generated module M killed by a power of π, over a principal ideal domain R with prime π". Tested on the witness: ℤ/p ⊕ ℤ/q is then excluded; for ℤ/p ⊕ ℤ/p³ the sentence gives depth(1) = 2 = the number of cyclic summands, which agrees with the Check "Concavity in the classical model" (0, 2, 3, 4, 4). Nothing else in 2.9 changes: (a)–(d) do not use the classical half.

**Summary.** One finding, two small corrections, no format note. The finding is a sentence of the classical comparison in 2.9 that is false at the generality it states (a module of finite length that is not killed by a power of π); the repair is five words. Every stated result of the 21 sections and of the supplier addition held up under recomputation, the nine Lean declarations say what the README says, and every supplier citation resolves to a section that states what is used. Three family suppliers exist only as accepted designs on the board; that is a fact for the human reviewers, not a finding.

## C01 — The Check "Nakayama needs ρ_B(U) = 0" of 2.9 uses a module outside the classical model

The Check (README line 349) takes ℚ_p/ℤ_p. What it says of that module is true (pM = M ≠ 0, and no power of p kills it), but ℚ_p/ℤ_p has infinite length, so with dim = ℓ it is not an object of the model in which the other Checks of 2.9 are computed, and a reader cannot evaluate 2.9(c) on it. A witness inside the model: M = ℤ/q over ℤ with π = p ≠ q has length 1, pM = M ≠ 0 (so U ≤ ρ_s(U) for every s) and p^B M = M ≠ 0 for every B. It is the same module that separates the hypothesis in R01.

## C02 — The Needs line of 2.9 cites the supplier addition by its layer and a description, while five other places cite it as ClassicalArithmeticCompletion §3.68

On the Needs line of 2.9 (README line 338) the addition is "ClassicalArithmeticCompletion Layer 3 (its section on torsion lengths and modules of type (B^m) over a principal ideal domain)"; the classical half of 2.9, the Locators of 2.10, the Dependencies paragraph of Layer 2, Scope and ownership, and the supplier contracts all write §3.68, the id the unit carries in the package's additions. A citation by layer and description was the form for a planned section; the unit is now written with its id, and a reader comparing the Needs line with the Dependencies paragraph of the same layer finds two forms for one section. Would read better as "ClassicalArithmeticCompletion §§3.4, 3.41 and 3.68" on the Needs line as well, with the remark in parentheses dropped (the sentence after the classical half already says that the routes use none of the three sections).

## Running table: Lean declarations

All nine are in `namespace TauCetiRoadmap.RestrictionSpacesOfStations`, with no section variables; every binder is in the declaration's own signature. Each elaborated type was compared with its README statement.

| Declaration | README | Binders (elaborated) | Instances computed | Result |
| --- | --- | --- | --- | --- |
| `rowSumSize` (def) | 1.20 | K field, number field; m, n `Fintype`; value in `NNReal` | m empty: `Finset.sup` over the empty set = 0 = N(A) of 1.20; (1, i) over ℚ(i): 1 + 1 = 2; column (1; i): max(1, 1) = 1 | agrees |
| `logHouse` (def) | 1.1 | K number field | x = 1/2 over ℚ: log max(1, 1/2) = 0; x = 3: log 3 | agrees |
| `rowHt` (def) | 1.1 | as `rowSumSize` | (1, i): log 2; empty rows: log max(1, 0) = 0 | agrees |
| `Clears` (def) | 1.2 | b : K, A, r : ℝ | b = 0: excluded by `b ≠ 0`; b = 2, A = (1/2), r = log 2: 2 ≠ 0, integral, 2·(1/2) = 1 integral, log 2 ≤ log 2, rowHt((1)) = 0 ≤ log 2: holds | agrees |
| `commonPrice` (def) | 1.2 | α arbitrary type | α empty: set = ℝ, `sInf` = 0; A = ((1/2)) over ℚ: inf{r ≥ log 2} = log 2 | agrees |
| `rowHt_mul_le` | 1.1(b) | l, m, n `Fintype` | A = B = (2): log 4 ≤ log 2 + log 2; m empty: AB = 0, 0 ≤ rowHt A + rowHt B; l empty: 0 ≤ 0 + rowHt B | true as typed |
| `rowHt_add_le` | 1.1(b) | m, n `Fintype` | A = B = (1): log 2 ≤ 0 + 1; A = −B: 0 ≤ … | true as typed |
| `exists_clears_of_commonPrice_lt` | 1.2(c) | `[Finite α] [Nonempty α]` | α infinite, A_i = (1/i): no b clears all, set empty, `sInf` = 0 < 1, conclusion false: `Finite` needed and present; α empty: conclusion vacuous | true as typed |
| `commonPrice_mul_le` | 1.2(c) | `[Finite α] [Nonempty α]` | A = B = ((1/2)): log 4 ≤ log 2 + log 2, equality; α = ℕ₊, A_i = (1/i), B_i = (i/2): prices 0, 0, product ((1/2)) has price log 2 > 0: `Finite` needed and present | true as typed |

Padding probe: none of the four theorems follows from one library lemma (each needs the laws of 1.20 and the log⁺ estimates, or the common denominator and an ε-argument). No `set_option`, no sorry'd data, no `lemma`, one module docstring that names the three headlines not statable and the carriers each lacks. Headlines of the README: sizes and prices (stated, four theorems); free bars (2.9(b), (d)), heights of decks (4.14(e), 4.15(c)), grading on pairs (5.19(b), (d)): not statable, since neither pinned library has length categories at a scale, the fields R_G, flows or decks (no declaration of those objects found in the pinned Mathlib or Tau Ceti).

## Running table: the adversarial pass on the README targets

| Statement | Instances tried | Values on each side | Result |
| --- | --- | --- | --- |
| 1.1(a) rowHt(A) ≤ r iff r ≥ 0 and rows ≤ e^r | no rows; r < 0 | N = 0, rowHt = 0: 0 ≤ r iff r ≥ 0; r = −1: left false, right false | holds |
| 1.1(b) sum law | A = B = (1) | log 2 ≈ 0.693 ≤ 0 + 1; without constant 0.693 > 0 | holds, constant needed |
| 1.1(b) rowHt(xA) ≤ logHouse x + rowHt A | x = 2, A = (1); x = 1/2, A = (1) | log 2 = log 2 + 0; 0 ≤ 0 + 0 | holds |
| 1.2(b) sum of cleared matrices | a = b = 2, A = B = (1/2), r = s = log 2 | ab = 4 clears (1) at max(log 4, log 4) = log 4 ≤ 2 log 2 + 1 | holds |
| 1.2(c) product law, sharp | (1/2)·(1/2) | rowPrice((1/4)) = log 4 = log 2 + log 2 | holds, Check true |
| 1.2 Check, empty family | α empty | set = ℝ, not bounded below, `sInf` = 0 | Check true |
| 1.3(a) weight(a + b) ≤ weight a + weight b | a = −b ≠ 0; a = 0; ‖a‖ = ‖b‖ = 1/4 | 0 ≤ 2; equal; max(1, ≤ 1/2) = 1 ≤ 2 | holds |
| 1.3(c) rounding identities | d = 1, A = B = (1/2); d = 0 | −1 of weight 1 ≤ e²; all five matrices 0 | holds |
| 1.3(c) product identity | expand the bracket | d²AB − ⌊dA⌉⌊dB⌉, so the right side is ⌊dA⌉⌊dB⌉ − d⌊dAB⌉ | holds; guards log d + u + v + 3 recomputed |
| 1.4(a) bounds | ℚ(i), b = (1, i), x = 1 + i | H = [[1, 1], [1, −1]], H′ = H/2, cost 0; har_id x = 2 ≤ 2·1·1; \|σx\| = √2 ≤ 2; c from \|σ\| ≤ √2: 1 ≤ 2·1·2√2 | holds |
| 1.4 identity \|σy\|² = (har_σ² + har_σ̄²)/2 | y = 1 + i | 2 = (4 + 0)/2 | holds |
| 1.4 cost bound of the library's kit | scaleCost ≥ 2 | 10(1 + log n)² + R ≤ 11 sc²; 11 sc² ≤ sc⁶ iff sc⁴ ≥ 11, and 2⁴ = 16 | holds |
| 1.5(b) | p = 2 | 1/2 ≤ 0.693 ≤ 2 | holds |
| 1.6(b) | (1, 2), t = 1 | ℓ = μ = 0.6931, ν = 0.5, self = 0.5·log(2.885) = 0.5298; 0.3466 ≤ 0.5 ≤ 0.6931; 0.25 ≤ 0.5298 ≤ 2 | holds |
| 1.6(c) on a cell | l = 1, r = 2, t = 1 | t(r − l) = 1 ≤ 2·0.693; 1·0.693 ≤ 1; l·ν_s = 0.5 ≤ 0.693 ≤ 1 = r·ν_s | holds |
| 1.7(c) u < r | r ≤ u | bar moderate at r, hence at u, against 1 ≺_v(u) bar | holds; matches OAI26lib Square/Station.lean (Settings.gaps, roof) |
| 1.20 | (1, i) and its transpose over ℚ(i); 0 × 0 identity | 2 and 1; N(1) = 0 | holds |
| 1.21 | ℚ(i), basis (1, i), a = i | R(i) = [[0, −1], [1, 0]]; det Ω = −2i, Ω⁻¹ = [[1/2, 1/2], [−i/2, i/2]], norms 2 and 1; bound 2 ≥ 1 | holds |
| 2.8(c), (d) | ℤ/p³, ρ_1 = p | Ker_1 length 1, Im_1 length 2, 1 + 2 = 3; pull law for ρ = id: dim U − leak(U, V) = dim(U ⊓ V) | holds |
| 2.9(a) | Free(U, B, m), t ≤ 0, t ≥ B | U ⊓ Ker_t: 0 = ρ_(B−t)U ≤ ρ_B U = 0; U = ρ_(≤0) U | holds |
| 2.9(b) midpoint and concavity | ℤ/p ⊕ ℤ/p³ | depth 0, 2, 3, 4, 4; φ at the minimum: φ(y) ≤ φ(2y − a) ≤ 2φ(y) | holds |
| 2.9(c) | B ≤ 0; 0 < s < B | ρ_B = id gives U = 0; s·dim U ≤ B·0 | holds |
| 2.9(d) one time | concavity at (t, s, B) | (B − s)depth(t) ≤ (B − t)sm − (s − t)Bm = t(B − s)m | holds |
| 2.9(d) hypothesis ρ_B U = 0 | ℤ/p ⊕ ℤ/p⁵, B = 3, m = 2, s = 1 | ℓ = 6, ℓ(pM) = 4 ≥ 4, p³M ≠ 0 | Check true |
| 2.9 classical half | ℤ/p ⊕ ℤ/q | depth(1) = 1, cyclic summands 2 | fails: R01 |
| 2.10(c) all three clauses | (ℤ/p²)² → ℤ/p²; p on ℤ/p² | (2, 2), kernel (2, 1), image (2, 1); kernel of length 1 not free of length 2 | holds |
| 2.10(e) at B = 0 | dim U = 0 | every m; dim U/0 = 0 | holds |
| 3.11(a) leak formula | k², p = first projection, U = k(1, 1) | 1 + 1 − 1 = 1 = leak(p(U), U) | holds |
| 3.11(c), (d) | diag view on k³; b < a | slice(1, 2) of rank 2 − 1; b < a forces 0 = 1, statements trivial | holds |
| 3.11(d) orthogonality | i < j | e_(x_i) − e_(x_i) − e_(x_(i−1)) + e_(x_(i−1)) = 0 | holds |
| 3.12(a) | leak(V, U) | (dim V − dim U) + leak(U, V) | holds |
| 3.13(c) | zero arrow, w = dim | 0 < dim U | Check true |
| 4.14(c) gap at 0, m = 0 | y = 0; gap_0 | 2ent x − ent x − 0; ent x − ent y = −log 2 | holds; m ≥ 1 needed |
| 4.14(c) change of deck | reduce | ent x + ent(z + my) ≤ ent(x + my) + ent(z + flip x): second form of PressureLawsAndTaggedPacketsPartV §1.2(e) at (flip x, z, my) | holds |
| 4.14(d) both | sum the two inequalities | d·ent map(x) − rank_x ≤ d·ent map(y) − rank_y + d·gap_1; 2[ent(k + ml) + ent(fx + m fy)] ≤ 2ent(x + 2my) + 2δ(x) | holds |
| 4.15(c) | sum the four bounds | ≤ ht d_p + ε + (S + mass)gap_2m(x, p̄) + 2Sδ(x) | holds |
| 4.15 Check S = 0 | y = 0 | quote (0, ent x): 0 + 0·ent x = 0, and h ≥ 0 | holds |
| 4.16 Check | point(5), support {0, 1} | ≤ holds, support fails | Check true |
| 5.17 trivial gauge | labels empty, ρ = id | pull law above; rank–nullity; dim U ≤ dim V + leak(U, V) | Check true |
| 5.18(b) | via U ⊓ V | D·dim U − D·dim(U ⊓ V) | holds |
| 5.19(b) rebate term | g = f∘fst + snd | D(leak(fU, V) + dim V) − leak(f red U, red V) − D·dim V | holds |
| 5.19(b) at f = id against M2 §7.5.5 | | dim(red U ⊓ red V) − dim red(U ⊓ V) | agrees with the comparison |
| 5.19(d) negative control | dim², two lines in a plane | 0 + 4 > 1 + 1 | Check true |
| §3.68 (iii) second form | concavity at (1, s, B) | (B − s)d(1) ≤ (B − 1)sm − (s − 1)Bm = (B − s)m, and d(1) ≥ m | holds |
| §3.68 (iv) | p on ℤ/p², B = 1 | kernel and image ℤ/p, M of type (2) | hypothesis π^B M = 0 needed, Check true |

## Supplier citations of the Needs lines

HyperfiniteLengthCategories and its Parts II and III were read in their accepted designs on the board (they have no README elsewhere); PressureLawsAndTaggedPackets and SimultaneousArithmeticRealizationPartII at the heads of the pull requests that add them; PressureLawsAndTaggedPacketsPartV in its board package; ClassicalArithmeticCompletion on main. "HLC" abbreviates HyperfiniteLengthCategories in this table only.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.4 | PressureLawsAndTaggedPackets §1.10 | yes | yes | Hartley coordinates identify K ⊗ ℝ with ℝ^(Arch K) |
| 1.5 | HyperfiniteLengthCategories 2.4 | yes (design) | yes | internal types, ★ |
| 1.5 | HyperfiniteLengthCategories 2.5 | yes (design) | yes | transfer |
| 1.5 | HyperfiniteLengthCategories 3.6 | yes (design) | yes | internal maps, finiteness, internal cardinality |
| 1.5 | HyperfiniteLengthCategories 3.7 | yes (design) | yes | 3.7(a) arithmetic, 3.7(c) ★ of log and of the ceiling |
| 1.6 | HyperfiniteLengthCategories 2.4 | yes (design) | yes | |
| 1.6 | HyperfiniteLengthCategories 2.5 | yes (design) | yes | |
| 1.6 | HyperfiniteLengthCategories 3.6 | yes (design) | yes | |
| 1.6 | HyperfiniteLengthCategories 3.7 | yes (design) | yes | |
| 1.6 | HyperfiniteLengthCategoriesPartII 1.2 | yes (design) | yes | 1.2(d) moderate elements |
| 1.7 | HyperfiniteLengthCategories 2.5 | yes (design) | yes | |
| 1.7 | HyperfiniteLengthCategories 3.6 | yes (design) | yes | |
| 1.7 | HyperfiniteLengthCategoriesPartII 1.1 | yes (design) | yes | 1.1(b): x ≺_g y gives \|x\| < \|y\| |
| 1.7 | HyperfiniteLengthCategoriesPartII 1.2 | yes (design) | yes | 1.2(b) v(⊥) = 2; (c) linear order; (d) moderate upwards |
| 1.7 | HyperfiniteLengthCategoriesPartII 4.12 | yes (design) | yes | 4.12(a) light sets, subsets |
| 2.8 | HyperfiniteLengthCategoriesPartIII 2.4 | yes (design) | yes | length categories, pins, zones |
| 2.8 | HyperfiniteLengthCategoriesPartIII 2.6 | yes (design) | yes | |
| 2.8 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (design) | yes | |
| 2.8 | HyperfiniteLengthCategoriesPartIII 2.8 | yes (design) | yes | 2.8(a) monotonicity of the leakage |
| 2.8 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (design) | yes | |
| 2.8 | HyperfiniteLengthCategoriesPartIII 3.10 | yes (design) | yes | |
| 2.8 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (design) | yes | 3.12(a) graph of a map |
| 2.8 | HyperfiniteLengthCategoriesPartIII 3.14 | yes (design) | yes | 3.14(b) relations |
| 2.9 | HyperfiniteLengthCategoriesPartII 3.9 | yes (design) | yes | 3.9(c) maximum of a legal map on [a, b] |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (design) | yes | 3.9(c): U ≤ V, dim V ≤ dim U give U = V |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (design) | yes | |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.14 | yes (design) | yes | 3.14(a) quotients, (b) images |
| 2.9 | ClassicalArithmeticCompletion §3.4 | yes (main) | yes | uniqueness; its route has the count of π^(s−1)T/π^sT |
| 2.9 | ClassicalArithmeticCompletion §3.41 | yes (main) | yes | invariant-factor form |
| 2.9 | ClassicalArithmeticCompletion Layer 3, the section on torsion lengths (§3.68) | the package's addition | yes | 3.67 is the last unit of Layer 3 on main, 3.68 is free; see C02 |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (design) | yes | 3.12(b), (c), (d) |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (design) | yes | injective maps |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.14 | yes (design) | yes | |
| 3.11 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (design) | yes | |
| 3.11 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (design) | yes | 3.12(a), (c) |
| 3.11 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (design) | yes | 3.13(c): endomorphisms form a ring |
| 3.12 | HyperfiniteLengthCategoriesPartII 1.1 | yes (design) | yes | |
| 3.12 | HyperfiniteLengthCategoriesPartII 1.2 | yes (design) | yes | |
| 3.12 | HyperfiniteLengthCategoriesPartII 2.6 | yes (design) | yes | 2.6(a): distinct elements differ by a non-tiny amount |
| 3.12 | HyperfiniteLengthCategoriesPartIII 1.1 | yes (design) | yes | 1.1(a) precisions, vanishing |
| 3.12 | HyperfiniteLengthCategoriesPartIII 2.8 | yes (design) | yes | 2.8(a), (b) |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.10 | yes (design) | yes | 3.10(b) |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (design) | yes | |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.14 | yes (design) | yes | |
| 3.13 | HyperfiniteLengthCategoriesPartII 4.12 | yes (design) | yes | 4.12(b) linearity |
| 3.13 | HyperfiniteLengthCategoriesPartIII 2.6 | yes (design) | yes | 2.6(a) least zone ⊥ |
| 3.13 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (design) | yes | |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (design) | yes | |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.10 | yes (design) | yes | |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (design) | yes | |
| 3.13 | HyperfiniteLengthCategoriesPartIII 4.15 | yes (design) | yes | 4.15(c) block formulas for maps |
| 3.13 | HyperfiniteLengthCategoriesPartIII 4.17 | yes (design) | yes | 4.17(a), (c) |
| 4.14 | PressureLawsAndTaggedPackets §1.7 | yes (open head) | yes | flows, Dom, requests, rebates |
| 4.14 | PressureLawsAndTaggedPackets §1.8 | yes (open head) | yes | Q(v, 0, exact(d, f)) ≤ d·ent(f) |
| 4.14 | PressureLawsAndTaggedPacketsPartV §1.1 | yes (board package) | yes | decks |
| 4.14 | PressureLawsAndTaggedPacketsPartV §1.2 | yes (board package) | yes | (c) data processing and its entropy form, (d), (e) in three forms, (f) |
| 4.14 | SimultaneousArithmeticRealizationPartII §1.1 | yes (open head) | yes | (a) budgets, (b) preorder, (d) good flows, (e) packing |
| 4.14 | SimultaneousArithmeticRealizationPartII §1.2 | yes (open head) | yes | (d) blocks |
| 4.15 | SimultaneousArithmeticRealizationPartII §1.1 | yes (open head) | yes | |
| 4.15 | SimultaneousArithmeticRealizationPartII §1.2 | yes (open head) | yes | |
| 4.16 | PressureLawsAndTaggedPackets §1.7 | yes (open head) | yes | |
| 4.16 | PressureLawsAndTaggedPacketsPartV §1.1 | yes (board package) | yes | |
| 4.16 | SimultaneousArithmeticRealizationPartII §1.1 | yes (open head) | yes | |
| 5.17 | HyperfiniteLengthCategoriesPartII 2.6 | yes (design) | yes | R_G |
| 5.17 | HyperfiniteLengthCategoriesPartII 4.12 | yes (design) | yes | residue sums |
| 5.17 | HyperfiniteLengthCategoriesPartIII 2.4 | yes (design) | yes | |
| 5.17 | HyperfiniteLengthCategoriesPartIII 3.14 | yes (design) | yes | 3.14(a): a zone as an object |
| 5.17 | HyperfiniteLengthCategoriesPartIII 4.17 | yes (design) | yes | a weight is legal by definition |
| 5.18 | HyperfiniteLengthCategoriesPartII 4.12 | yes (design) | yes | |
| 5.18 | HyperfiniteLengthCategoriesPartIII 2.6 | yes (design) | yes | |
| 5.18 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (design) | yes | 2.7(c) |
| 5.18 | HyperfiniteLengthCategoriesPartIII 2.8 | yes (design) | yes | |
| 5.18 | HyperfiniteLengthCategoriesPartIII 4.15 | yes (design) | yes | |
| 5.18 | HyperfiniteLengthCategoriesPartIII 4.17 | yes (design) | yes | 4.17(c) |
| 5.19 | HyperfiniteLengthCategoriesPartII 4.12 | yes (design) | yes | f(i) ≤ Σ f for f ≥ 0 |
| 5.19 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (design) | yes | 2.7(d), (e) |
| 5.19 | HyperfiniteLengthCategoriesPartIII 4.17 | yes (design) | yes | the axiom is w(U × V) ≤ w(U) + w(V), equality in 4.17(a); the 5.19 Check on dim² agrees |

## The supplier addition (ClassicalArithmeticCompletion §3.68)

Reviewed as part of the package. It belongs to that roadmap (the structure of finitely generated torsion modules over a principal ideal domain) and to its Layer 3, where §§3.4, 3.41, 3.49 and 3.56 stand; it is stated for every principal ideal domain and prime element, not for the consumer's case; the id 3.68 is the next free one (3.67 is the last unit of Layer 3 on main, and no line of that README mentions 3.68); its form is that of 3.67 (heading, statement, hypothesis line, source in parentheses, "To prove this", Checks, Needs); it carries no record line and no gap. Its source is cited with locators that the supplier's README (Theorem 5.7, p. 16) and this README (Example 5.32, p. 23) already give, and the supplier's References already list the work. (i)–(iv) and the four Checks were recomputed (table above). The pinned declarations it names exist: `TauCeti.length_quotSMulTop_eq_length_torsionBy` (TauCeti/RingTheory/Length/Kernel.lean), `Module.Baer.injective` (Mathlib/Algebra/Module/Injective.lean), `Module.free_of_flat_of_isLocalRing` (Mathlib/RingTheory/LocalRing/Module.lean). No statement of types (B^m), of the concavity of t ↦ ℓ(M/π^tM) or of the one-time criterion was found in the pinned libraries or in another roadmap. The package adds no list line and no Lean declaration to the supplier.

## Checks run

Dependency check, output:

    depcheck: 138 roadmaps, 683 edges, 0 problem(s)

No UPWARD, CYCLE or moved line.

Section check, output:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); SimultaneousArithmeticRealizationPartII (#8905 at 31ebd7a)
    sections: 0 finding(s) against dde383d0208e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The section check reads none of the citations of HyperfiniteLengthCategories and its Parts II and III, because no roadmap of those names is in the tree or in an open pull request. On a test copy in which one citation of Part II and one of Part III carried the section sign, the check read every citation of those two parts on the Needs lines, signed or not (13 of Part II and 39 of Part III, each as "no roadmap has that name"), and still none of the ten of Part I. So the form "name, then one id" is read item by item once the name is known, and no id is dropped or taken for a section of this roadmap; the edges become visible when the three roadmaps exist. This is reported to the human reviewers below.

## Verified sound

- Declarations read: 9 of 9, each against its README statement and its elaborated type; all true as typed; no padding; the three headlines not statable are named in the module docstring with what each lacks.
- Targets read: 21 sections of the README (1.1–1.7, 1.20, 1.21, 2.8–2.10, 3.11–3.13, 4.14–4.16, 5.17–5.19), every clause and route, and the unit §3.68; one false sentence (R01), outside the stated results.
- Checks tested: 56 Checks of the README, the 7 convention witnesses and the 4 Checks of §3.68, each recomputed; all true; one is outside its model (C01).
- Locators verified: 18. OAI26TSF: §7.5.5 and Definition 7.52 (p. 160), §10.2.1 (p. 277), Definition 10.13 and the requirements after it (p. 279), Definitions 10.19 (p. 282) and 10.20 (p. 283), 16.1.2 and Definition 16.2 (p. 437, continuing on p. 438), Definition 16.3 (p. 438), Definition 16.14 (p. 447). OAI26BSD: §3.4.1 and Definitions 3.28 and 3.29 (pp. 50–51), Definition 3.30 (p. 51), Definition 3.81 (p. 104). Con25PID: Theorem 5.7 and its proof (p. 16), Example 5.32 (p. 23). OAI26lib: Square/Station.lean, the declarations named in 1.5 and 1.7. The comparisons the README draws with the manuscripts (the cost with the factor 1/n, K standard in M2 and internal in M1, the prime menu, the band cap in [.54, .58], nt integral, the bound Ctν log(2/λ), the two height requirements, the action T_t with transitions, separation with rebate and the correction to supermodularity) say what those passages say.
- Pinned declarations checked: 29 of Mathlib and 4 of Tau Ceti named in the README and the unit; all exist under the names given (`NumberField.house`, `NumberField.house_mul_le`, `NumberField.Embeddings.card`, `Matrix.linfty_opNorm_def`, `Matrix.linfty_opNNNorm_def`, `Matrix.linfty_opNNNorm_mul`, `Matrix.linfty_opNorm_mulVec`, `IsLocalization.exist_integer_multiples_of_finite`, `Real.sInf_of_not_bddBelow`, `round_two_inv`, `round_neg_two_inv`, `abs_sub_round`, `round_eq_zero_iff`, `Real.log_two_gt_d9`, `Real.log_le_self`, `Real.one_sub_inv_le_log_of_pos`, `Real.log_le_sub_one_of_pos`, `IsIdempotentElem.one_sub`, `CompleteOrthogonalIdempotents`, `Submodule.gc_map_comap`, `Algebra.discr_not_zero_of_basis`, `Algebra.discr_eq_det_embeddingsMatrixReindex_pow_two`, `Algebra.leftMulMatrix_eq_repr_mul`, `Algebra.leftMulMatrix_injective`, `NumberField.basisMatrix`, `NumberField.inverse_basisMatrix_mulVec_eq_repr`, `NumberField.house.basis_repr_norm_le_const_mul_house`, `Module.Baer.injective`, `Module.free_of_flat_of_isLocalRing`; `TauCeti.house`, `TauCeti.house_eq_numberField_house`, `Matrix.mulHeight`, `TauCeti.length_quotSMulTop_eq_length_torsionBy`).
- Sibling citations checked: 77 items of the Needs lines (table above), all found and all stating what is used; the compared-only sections exist (UnboundedOperators §1.5, GraphConnectivityAndFlows §4.1, SlopesOfHermitianVectorBundles §§1.4 and 1.5), as do the homonyms of "Words with other meanings" that I opened (PressureLawsAndTaggedPacketsPartIV §2.2, ActivationOfProjectedProducts §4.10, SimultaneousArithmeticRealizationPartIV §2.4, PressureLawsAndTaggedPackets §2.12) and PrismAPI in PressureLawsAndTaggedPacketsPartIII §3.7.
- Ownership: no roadmap on main, open pull request or board package I searched states the row height, clearing prices, guards, kits, rolling actions, free bars, radial views, the height b or gauges; the family's later parts and the consumers cite this roadmap for them. No fully qualified name of `Suggested.lean` is declared by another roadmap.
- Policy: the change is the package folder alone (README, Suggested.lean, the additions record and its one unit, the metadata, the package report); no pull-request number, process word, machine path, `set_option` or `lemma` in the README, the Lean file or the unit; every section has a Needs line, a status and locators.
- Merge order: every supplier is on main or earlier in the order (HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartIII, PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartV, SimultaneousArithmeticRealizationPartII); none is on the list of roadmaps not to be cited.
- Filed text: 26 sections compared (Scope, the statuses, Owned elsewhere, Notation, §§1–19, the three additions, Why it matters, Known sources); departures: none. The two rows `corrected: F03` (4.14(c) and (d), "Under the flow laws") were checked against that finding: in a flow with every cost 1, gap_m(x, 0) = 2 − 1 − 1 = 0 ≠ 1 = ent x, and PressureLawsAndTaggedPacketsPartV §1.2 proves the laws of ent used only for a flow satisfying the flow laws; the correction is right, and the comparison that needs no law keeps its remark. The additions of filed §§1 and 4 are stated here as 1.20 and 1.21 with a sentence on where they belong, and the addition of filed §9 is placed at the end of the supplier's Layer 3 as §3.68 rather than "after §3.41": moved, not departures. The filed citation of the common denominator (filed §2) is carried as the Mathlib lemma the filed text itself names.

Source independence: 9 passages compared with 4 sources (OAI26TSF 16.1.2 and Definitions 16.2, 16.3, the requirements after Definition 10.13, §7.5.5; OAI26BSD Definitions 3.29, 3.30; Con25PID Theorem 5.7's proof and Example 5.32; OAI26lib Square/Station.lean), none shared beyond standard terms of two or three words; largest share OAI26lib, 21 of 43 locator lines; contents compared with OAI26lib only through the file paths the README gives, since the library's tree is not among the texts I could read: the 19 sections §§1–19 correspond to one to three files each and the five layers to its folders (Square and Glaze, HX, Lens, Flow, QBar), a division the filed text prescribes and the family cites by number.

Research link: The README's Summary and the two manuscripts place this vocabulary under one step of the machine-written formal proofs (OpenAI, 2026) of the zeros of elliptic L-functions on the central line, rank equal to the order of vanishing, and finiteness of Tate–Shafarevich groups; the notions restate OAI26TSF §§7.5.5, 10.2.1, 16.1 and OAI26BSD §3.4.1. Rests on the README and on those passages.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headline targets and central notions are those of the OpenAI mathematics collection's Lean library (openai/math, lean/OAI), unrefereed; the decision meets the tests of published mathematics, personal mathematics, and importance and fit. The field is mathematics (number theory, length categories). No cited author matches the pull request's author. The classical sections 1.20, 1.21 and §3.68 are textbook facts.

## Not verifiable

- The declaration names of OAI26lib in the Locators lines, other than those of Square/Station.lean: the other 29 files of the library are not among the texts I could read. The statements were checked as mathematics instead.
- That the collection's Lean development proves Calibrates with d = 6 through a kit of cost 10(1 + log n_K)² + R_K (1.4, Scope): the files RC/Place/Calibrate.lean and RC/Place/Frame.lean were not readable. The arithmetic of the bound was checked.
- The sections of HyperfiniteLengthCategories and its Parts II and III as they will stand in their packages: only their accepted designs exist. Ids and statements were checked against those designs.
- Whether the legality of the map φ in the route of 2.9(b) (a combination of depths, as a map R_G → R_G) follows from the legality clauses of 2.8(a) and HyperfiniteLengthCategoriesPartIII §3.9 in the form HyperfiniteLengthCategoriesPartII §3.9(c) needs: the route asserts it, and I could not read the library's proof (RC/HX/BarDepth.lean).

## Source issues

- none

## For the human reviewers

- **Order of merging.** HyperfiniteLengthCategories and its Parts II and III are accepted designs on the board, earlier in the merge order, with no pull request in the roadmap repository; this README cites 62 of their sections, which no tool can resolve until they exist there.
- **Where 1.20 and 1.21 belong.** The filed text (§§1 and 4, board issue 41560) places these two statements in LinearFormsInLogarithms §3.2, a roadmap on main that this board does not cite as a supplier; the package states them here and says so in words.
- **Not tested.** OAI26lib has the largest share of the locators (21 of 43 lines); only one of its files was readable, so the wording of 18 sections and the arrangement were not compared with it directly (README, Locators lines; `sources.toml`, entry OAI26lib).
- **Licence.** The sources are the openai/math repository (Apache-2.0 per its LICENSE; manuscripts described there as machine-written and unrefereed). The Lean of `Suggested.lean` shares the names `rowHt`, `commonPrice` with that library's Square/RowHt.lean and Square/RowPrice.lean, which I could not open to compare statements.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ad1d2bc75a8a974868c61401493e7cd7d93d7e1f", "job": "RT-RestrictionSpacesOfStations~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x66"} -->
