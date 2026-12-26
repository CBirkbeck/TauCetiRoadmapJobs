<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46627#issuecomment-8096109157 -->
Review (claude) of c5d8d67

Verdict: accepted

**Source independence:** 13 passages compared with 2 sources (the eight comparisons with OAI26TSF at their paragraphs; five definitions with the docstrings of OAI26lib in Reef/Surf.lean), none shared; a search for common runs of five or more words between the package and the cited pages and files returns only formulas and the paragraph titles the README cites as titles; largest share OAI26lib, 22 of 31 locators; contents compared with OAI26lib (a file tree) and with OAI26TSF §13.2.5, whose four paragraphs treat what Layers 2–5 treat in an order the needs lines force except between Layers 3 and 4, Layers 0, 1 and 6 having no counterpart: independent.

**Research link:** 5.19(b) and 6.20 are the first half of the extraction theorem for Gaussian flags, OAI26TSF Theorem 13.5 (OpenAI, 2026), which the README's Summary says the collection's assemblies on elliptic L-functions and Tate–Shafarevich groups use; 4.11 is a lattice form of Fano's theorem, 1.1(a) the CN inequality. Rests on the README and OAI26TSF §13.2.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published and personal mathematics for OAI26lib and OAI26TSF (openai/math at 25d68c0, unrefereed, read), which carry 5.19(b), 6.20 and the cases of 0.21, 0.22 and the lattice Fano inequality. Field: mathematics. Author names: none match. Fit: the family's planned carriers.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: nothing I recomputed in the fifteen sampled sections, in the two Layer 0 statements, in the section added to ProjectiveConfigurationTheorems or in the chain to the two headline theorems is false, every filed statement is carried, and the Lean file elaborates with `sorry` as its only warning. There are two small corrections (four needs lines that omit an earlier section of this roadmap whose definitions the statement uses, and one Mathlib file named for a declaration that lives in another file) and one format note; none blocks.

## C01 — Four needs lines omit an earlier section of this roadmap whose definitions the statement uses

A reader who schedules work from the needs lines would start four sections before the section that defines the words of their statements. Statement 3.9(c) (line 378) begins "If Weir(g, T, X, m)", and Weir is defined in 3.8(c); the needs line of 3.9 (line 385) and the entry for 3.9 in the Dependencies of Layer 3 list 1.1 and 2.2 only. Statement 5.15(a) (line 546) sets hit = topHit and hit = bottomHit, which 4.12(c) defines; the needs line of 5.15 (line 556) lists 1.1 and 2.2. Statements 4.14(b) and (c) (lines 511–512) assume Two(V), defined in 4.11; the needs line of 4.14 (line 521) lists 2.2, 4.12 and 4.13. Statement 5.19(a) (line 635) uses a pier, braid and duo, defined in 4.13(c); the needs line of 5.19 (line 642) lists 4.11 and 4.14 but not 4.13. In each case the missing section is reached through another listed one or is earlier in the build, and none of the four additions closes a cycle (3.8 does not need 3.9, 4.12 does not need 5.15, 4.11 does not need 4.14, 4.13 does not need 5.19), so no stated result is touched. Add 3.8 to the needs of 3.9, 4.12 to those of 5.15, 4.11 to those of 4.14 and 4.13 to those of 5.19, in the needs lines and in the Dependencies paragraphs of Layers 3, 4 and 5.

## C02 — The file named for `Set.OrdConnected` does not declare it

Under "From Mathlib" (line 721) the contracts give `Mathlib/Order/Interval/Set/OrdConnected.lean` as the file of `Set.OrdConnected`. At the pin the class is declared in `Mathlib/Order/Interval/Set/Defs.lean` (`class OrdConnected (s : Set α) : Prop`, in the namespace `Set`); the file the README names holds lemmas about it and no declaration of it. A reader who opens the named file to read the definition does not find it. Name `Mathlib/Order/Interval/Set/Defs.lean`. The other files named in the contracts are right: I opened `IsModularLattice.sup_inf_le_assoc_of_le` and the `OrderDual` instance in `Mathlib/Order/ModularLattice.lean`, `Prod.instLattice` in `Mathlib/Order/Lattice.lean`, `Equiv.Perm.extendDomain` in `Mathlib/Logic/Equiv/Basic.lean`, `Antisymmetrization` and `toAntisymmetrization` in `Mathlib/Order/Antisymmetrization.lean`, `AddSubgroup` in `Mathlib/Algebra/Group/Subgroup/Defs.lean`, `LatticeHom` in `Mathlib/Order/Hom/Lattice.lean`, and `TauCeti.ConvexSubgroup`, `quotientLinearOrder` and `quotientIsOrderedMonoid` in `TauCeti/Algebra/Order/Group/ConvexSubgroup.lean`.

## N01 — Needs lines name the board-only suppliers without section ids, and 4.11 cites the added section by layer and title

Nineteen needs lines read "the sections of … that the Dependencies of this layer list for this section", and the needs line of 4.11 cites "ProjectiveConfigurationTheorems Layer 1 (its section on the lattice form of Fano's theorem)" where the route, the Dependencies, the scope and the contracts say ProjectiveConfigurationTheorems §1.4. The ids are all present, with signs, in the Dependencies paragraphs, and I checked each of them (table below). Once the suppliers of the family and the added section are in the tree, write the ids on the needs lines themselves.

## Adversarial pass

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.21(i), triangle for rel | general (V1), (V2) | val(a ⊓ b) + val(b ⊓ c) = val((a ⊓ b) ⊔ (b ⊓ c)) + val(a ⊓ b ⊓ c) ≤ val(b) + val(a ⊓ c) | holds in any ordered abelian group | none |
| 0.21(iii) read in Λ, and `exists_valuationQuotient` | q(a) < q(b) | rel(a, b) ∈ N, rel(b, a) ≥ 0 and ∉ N, so rel(b, a) exceeds every element of N; val b − val a = rel(b, a) − rel(a, b) > 0 and ∉ N | holds | none |
| 0.21, degenerate N | N = Λ; N = 0 on the chain 0 < 1 with val 0, 1 in ℤ | Q a point, no strict pair; rel(1, 0) = 1 ∉ 0, Q = L | holds | none |
| 0.21, Λ = ℤ, N = 0, instantiated in Lean | a lattice with val : L → ℤ | the statement gives a modular Q with q a = q b ↔ val(a ⊔ b) = val(a ⊓ b); the hypothesis on N is met by the order-connected singleton {0} | elaborates, no extra hypothesis needed | none |
| 0.21 Checks | ℝ × ℝ lexicographic, N = 0 × ℝ, val (0,0), (0,1), (1,0); ℤ with 2ℤ, val 0, 1, 2, 3; two lines of K² | rel(a, 0) = (0,1) ∈ N, rel(b, a) = (1,−1) ∉ N; rel(c, a) = 2, rel(a, b) = 0, rel(c, b) = 1; rel(ℓ₁, ℓ₂) = 1 | all three true | none |
| 0.22 / `stop_of_fano`, the bases of the route | (e₁, e₂₃, e₂), (e₂, e₁₃, e₃), (e₃, e₁₂, e₁), (e₂₃, e₁₃, e₁₂₃), (e₁₂₃, e₂₃, e₁₃) | each map Bool³ → Bool³ inverted by hand, e.g. from (p₂+p₃, p₁+p₃, p₁+p₂+p₃) the sum of the three is p₃; thresholds 2·3/10 + 1/20 = 13/20 ≤ 16/20, 2·1/10 + 1/20 = 5/20 ≤ 6/20 | bases; thresholds hold in every ordered field | none |
| 0.22, the three uses of the first step | X = Φ(e₁₂₃, h), A, B, D = Φ(e₁, l), Φ(e₂, l), Φ(e₃, l) | X ≤ A ⊔ Φ(e₂₃, μ), Φ(e₂₃, μ) ≤ B ⊔ D, A ⊓ (B ⊔ D) ≤ ⊥, so (X ⊔ A) ⊓ (B ⊔ D) ≤ Φ(e₂₃, μ); the two rotations alike; then Φ(e₁₂, μ) ≤ Φ(e₂₃, l) ⊔ Φ(e₁₃, l) | conclusion follows; agrees step by step with OAI26lib Reef/Trio.lean (stop) | none |
| 0.22 Checks | 𝔽₂-subspaces of 𝔽₂^Trio with Φ(w, t) = 𝔽₂·w; ℚ^256 with Φ(w, t) = ℚu_w for t < 1/4 | (xor): x ⊕ y = x + y ∈ 𝔽₂x + 𝔽₂y; (ind): x, y, z independent for a basis; dim Φ(e₁₂₃, 8/10) = 1 ≠ 0. Second: 2s + 1/20 ≥ 1/4, left side 0; three distinct lines independent | both true; the first shows Fano is needed | none |
| ProjectiveConfigurationTheorems §1.4, both inclusions | x = a + b + d; x = a + v = b + w = d + z | (x − a) + (x − b) + (x − d) = 2x; y = 2x − a − b − d = w + z − a = v + z − b = v + w − d ∈ A ∩ B ∩ D | hold with halving of the right sides | none |
| §1.4 Checks | ℤ³ and 𝔽₂³, coordinate lines and the line of (1,1,1); 𝔽₂³ and ℚ³, coordinate planes and x₁ + x₂ + x₃ = 0 | meets spanned by (0,1,1), (1,0,1), (1,1,0), determinant 2 over ℤ, even coordinate sum; over 𝔽₂ the three planes meet in the line of (1,1,1) and 1+1+1 = 1 ≠ 0; over ℚ they meet in 0 | true | none |
| 2.2(c) | one atom, (u, r) = (1, 1/2), (1, −1/2), (0, −1) | ex = 1/4, 9/4, 1+1 = 2; 1/4 + 9/4 = 5/2 = 2(1 + 1/4); u² ≤ 2ex + 2r² reads 1 ≤ 1 and 0 ≤ 4 + 2 | both identities hold for r of either sign | none |
| 2.2(d) | sizes | 2^60·β^1500·Slack_700000001·β² ≤ β^1504 since 2^60·Slack_700000001 ≤ β² | holds | none |
| 2.4(c), the constant and the cases n = 0, |S| | {i}, n = 1 | share ≥ 1/8, echo ≥ r·dim V/(4·10^6), c₀ = 8·16·10^12 = 1.28·10^14; then |S| + 1 ≤ c₀·2^200·(n + 1/Q_0)², which is < 1 at n = 0 | holds; n ≥ 1 and |S| ≤ extent follow | none |
| 2.5(b) | n = 3 and n = 5; tails at n′ = n·Q_(i+1) | (3 + 1/Q_0)/(1/Q_0) = 3Q_0 + 1 ≤ 4 + 3Q_0; (4m + 3 + 1/Q_0) ≤ (4 + 3Q_0)(m + 1/Q_0); (n + 1/Q_0)/(nQ) ≤ 2/Q | holds | none |
| 2.6 Checks, 2.6(b) | A = K = {1}, B = {1, 2}; a pure σ | write(read x) has 0 at position 2; σ fixes the bits of S (energy 0) or is focused; as OAI26lib Reef/Drag.lean (gate_of_focus) | true | none |
| 2.7 | sizes; the gate clause | extent·|A| ≤ β³; (extent + 1)·|f| ≤ β³ + β ≤ 2β³ ≤ β^100; push(u, σ) = φ(c) is focused on block S′ when σ is | holds | none |
| 3.8 | Ridge at (water, 509999960), (water, 509999990), (wave, 509999930); the brake | Q_509999962 water-moderate, Q_509999992 not, Q_509999932 wave-moderate; c/((1 + c)(m + 1)) ≤ 1 | Checks true; QS_509999960 = wave, QS_509999930 = beach | none |
| 3.9, 3.10 | k = 2, n = 0; Loud | excess(sewBox X, sewBox Y, r) = 2·excess; ex(Y, 1) ≥ 2D_Y + 2dim W − prints·ex(X, −1) = prints·(ex(X, 1) − 2B) | holds | none |
| 4.12(b), (c) | const_(1/2) on dim 1; X = Y = const_(3/8), t = 3/4, s = 3/8 and 1/2 | cut at 1 is ⊥, at −1 is ⊤, at 1/4 is ⊤; at s = 1/2 Lk(⊤, ⊥) = 1; atoms with x ≥ t, x + y < s have x ≥ strip, y < −strip | Checks true; absorption and Quiet clauses follow | none |
| 4.13(c) | (e₁₂, e₁₃, e₂₃) | e₁₂ ⊕ e₁₃ ⊕ e₂₃ = 0, four values, 4^|R| < 8^|R| | Check true | none |
| 4.14 | thresholds; the atom bound | 2s + 9·strip = 0.209 ≤ 0.25; 1/10 − 4·strip = 0.096 ≥ 0.001; (x − 1 − y)₊ ≤ (x − r − y)₊ + (r − 1), 0 unless x > 1 − strip > 9/10 | holds; contradicts Loud through the tail clause at i = 0 | none |
| 5.15(a) | plus and minus sides | (strip − grain)² ≈ 10^(−6) ≥ 10^(−8); (10^(−4) − grain − 10^(−6))² ≈ 9.6·10^(−9) ≥ 10^(−10); start = 0 would break the mass bound | holds | none |
| 5.18 | change at b = ∅; tails at i = 509999990 | 3D(X(a), X(∅))/t + (2/t + t)·D(X(∅), 0) with t = res v(wave); grain² = 1/Q_509999970² is wave-tiny, not water-tiny | holds; Checks true | none |
| 5.19(b), 6.20 | the chain against the suppliers | each hypothesis supplied: Two from having no port and 4.11(a); s ⊆ duo, block(a) ∩ duo = ∅, |Reed| ≤ rowCap; the five fields in the order of OAI26lib Fields.lean (Equipped.fields) | agrees | none |
| 1.1 Checks | three lines in a plane | bend = 1/2; d(mid, Z)² = 1/2 + 1 − 1 = 1/2 and 1/2 + 1 = 3/2 = (2 + 2)/2 − 2/4; quadGap = 8 − 2 = 6 ≥ 2 | true | none |

## Supplier citations of the sections

The needs lines send to the Dependencies paragraphs for the ids of the board-only suppliers; the table has one row for each citation those paragraphs make.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.21 | HyperfiniteLengthCategoriesPartIII §0.21 | accepted design on the board | yes | reads §§2.1, 3.1(a)–(b), 3.2 of the valuation roadmap in an ordered group; says it does not cover §3.3 |
| 0.21 | ContinuousRankLatticesAndFiltrationsPartIII §2.1 | head of its open pull request | yes | (b), (c), (d), (h) as used in the route of 0.21 |
| 0.21 | ContinuousRankLatticesAndFiltrationsPartIII §3.1 | head of its open pull request | yes | (a)–(b) for a strictly increasing val with (V1) |
| 0.21 | ContinuousRankLatticesAndFiltrationsPartIII §3.2 | head of its open pull request | yes | a lattice with a positive valuation is modular |
| 1.1 | HyperfiniteLengthCategoriesPartVI §3.10 | accepted design on the board | yes | (b): d² = pair + pair − 2·pair for flags |
| 1.1 | HyperfiniteLengthCategoriesPartVI §4.13 | accepted design on the board | yes | CN inequality, quadGap (sides minus diagonals), excess, Rect, tapes, menus |
| 1.1 | HyperfiniteLengthCategoriesPartVI §4.14 | accepted design on the board | yes | sectors, obj, see; (a) dim obj(s) = dim hi − dim lo; (c) fat; (d) norm of a midpoint |
| 1.1 | HyperfiniteLengthCategoriesPartVI §4.15 | accepted design on the board | yes | (b) Σ excess of slices ≤ excess; (c) loss and the edge bound; (d) the bound with charges |
| 1.1 | HyperfiniteLengthCategoriesPartVI §4.16 | accepted design on the board | yes | (a) trim of a slice within center ± h; (c) the moment estimate |
| 1.1 | HyperfiniteLengthCategoriesPartIV §1.4 | accepted design on the board | yes | (d): +, shift, scale, clamp and their cuts |
| 1.1 | HyperfiniteLengthCategoriesPartIV §2.5 | accepted design on the board | yes | (f) the levelwise comparison of integrals |
| 1.1 | HyperfiniteLengthCategoriesPartIV §2.6 | accepted design on the board | yes | (b): lift is linear in the function |
| 1.1 | HyperfiniteLengthCategoriesPartIV §2.7 | accepted design on the board | yes | tr, over and d₁ |
| 1.1 | HyperfiniteLengthCategoriesPartIV §3.9 | accepted design on the board | yes | a joint frame of two flags with codes x, y and x + y ordered |
| 1.1 | HyperfiniteLengthCategoriesPartIV §3.10 | accepted design on the board | yes | (c) moment and pair, pair symmetric |
| 1.1 | HyperfiniteLengthCategoriesPartII §4.12 | accepted design on the board | yes | small types; residue sums and averages, reindexing |
| 2.2 | HyperfiniteLengthCategoriesPartVI §2.5 | accepted design on the board | yes | (d): tail(X, Y, a)² + tail(Y, X, −a)² = d(shift(X, a), Y)² |
| 2.2 | HyperfiniteLengthCategoriesPartVI §2.7 | accepted design on the board | yes | (a): tail is monotone, subadditive along a middle point, and scales |
| 2.2 | HyperfiniteLengthCategoriesPartVI §3.10 | accepted design on the board | yes | (b): d² = pair + pair − 2·pair for flags |
| 2.2 | HyperfiniteLengthCategoriesPartVI §4.13 | accepted design on the board | yes | CN inequality, quadGap (sides minus diagonals), excess, Rect, tapes, menus |
| 2.2 | HyperfiniteLengthCategoriesPartIV §1.2 | accepted design on the board | yes | flags, cuts, within [a, b], boxes |
| 2.2 | HyperfiniteLengthCategoriesPartIV §3.9 | accepted design on the board | yes | a joint frame of two flags with codes x, y and x + y ordered |
| 2.2 | HyperfiniteLengthCategoriesPartII §1.1 | accepted design on the board | yes | ≼_g with |x| ≤ s_gⁿ|y| |
| 2.2 | HyperfiniteLengthCategoriesPartII §1.2 | accepted design on the board | yes | moderate and tiny elements and their closure laws |
| 2.2 | HyperfiniteLengthCategoriesPartII §2.6 | accepted design on the board | yes | val an ordered-field embedding; the laws of res |
| 2.2 | HyperfiniteLengthCategoriesPartII §4.12 | accepted design on the board | yes | small types; residue sums and averages, reindexing |
| 2.2 | HyperfiniteLengthCategoriesPartII §5.14 | accepted design on the board | yes | Q_i, QS_i, Slack_i and their gaps |
| 2.2 | HyperfiniteLengthCategories §3.6 | accepted design on the board | yes | internal maps, predicates and finiteness |
| 2.2 | HyperfiniteLengthCategories §3.8 | accepted design on the board | yes | testable types |
| 2.2 | HyperfiniteLengthCategories §4.9 | accepted design on the board | yes | legal elements and families |
| 2.2 | ExtractionOfGaussianFlagsPartIII §1.1 | accepted design on the board | yes | (a) types with air; (b) Col, Row with 2^60·cols^15 rows, vertices |
| 2.2 | ExtractionOfGaussianFlagsPartIII §2.9 | accepted design on the board | yes | masks |
| 2.2 | ExtractionOfGaussianFlags §2.7 | accepted design on the board | yes | (a) LocStep and the eight clauses of a located cube; (b) Produces; (f) Fields |
| 2.3 | HyperfiniteLengthCategoriesPartII §5.14 | accepted design on the board | yes | Q_i, QS_i, Slack_i and their gaps |
| 2.3 | HyperfiniteLengthCategories §2.5 | accepted design on the board | yes | transfer and the quotation ★ |
| 2.4 | HyperfiniteLengthCategoriesPartII §1.1 | accepted design on the board | yes | ≼_g with |x| ≤ s_gⁿ|y| |
| 2.4 | HyperfiniteLengthCategoriesPartII §3.8 | accepted design on the board | yes | maxima of legal families |
| 2.4 | HyperfiniteLengthCategoriesPartII §4.12 | accepted design on the board | yes | small types; residue sums and averages, reindexing |
| 2.4 | HyperfiniteLengthCategoriesPartII §5.14 | accepted design on the board | yes | Q_i, QS_i, Slack_i and their gaps |
| 2.4 | ExtractionOfGaussianFlagsPartIII §1.1 | accepted design on the board | yes | (a) types with air; (b) Col, Row with 2^60·cols^15 rows, vertices |
| 2.4 | ExtractionOfGaussianFlagsPartIII §2.11 | accepted design on the board | yes | the deck Col[0, short) |
| 2.4 | ExtractionOfGaussianFlagsPartIII §2.17 | accepted design on the board | yes | cubes, focused, local, μ, the five raw clauses; (c) the raw cube theorem |
| 2.4 | ExtractionOfGaussianFlagsPartII §4.15 | accepted design on the board | yes | (c) Gossip; (d) gossip on every stack of an equipped object |
| 2.4 | ExtractionOfGaussianFlags §2.4 | accepted design on the board | yes | stacks; (b): closed under injections, surjections, sectors, powers and products over types small at ledgerD and at G |
| 2.4 | ExtractionOfGaussianFlags §2.5 | accepted design on the board | yes | (b) equipment gives ledgerD ≤ G and G < H; (c) no port: dim 1, id + id injective, a clock with failed expansion |
| 2.5 | HyperfiniteLengthCategoriesPartVI §2.7 | accepted design on the board | yes | (a): tail is monotone, subadditive along a middle point, and scales |
| 2.5 | HyperfiniteLengthCategoriesPartVI §3.10 | accepted design on the board | yes | (b): d² = pair + pair − 2·pair for flags |
| 2.5 | HyperfiniteLengthCategoriesPartVI §4.13 | accepted design on the board | yes | CN inequality, quadGap (sides minus diagonals), excess, Rect, tapes, menus |
| 2.5 | HyperfiniteLengthCategoriesPartIV §1.4 | accepted design on the board | yes | (d): +, shift, scale, clamp and their cuts |
| 2.5 | HyperfiniteLengthCategoriesPartII §1.1 | accepted design on the board | yes | ≼_g with |x| ≤ s_gⁿ|y| |
| 2.5 | ExtractionOfGaussianFlagsPartIII §1.4 | accepted design on the board | yes | ren(p) = align(sew p) |
| 2.5 | ExtractionOfGaussianFlagsPartIII §2.15 | accepted design on the board | yes | (a): a permutation moving one block onto another, fixing the rest |
| 2.5 | ExtractionOfGaussianFlagsPartIII §2.17 | accepted design on the board | yes | cubes, focused, local, μ, the five raw clauses; (c) the raw cube theorem |
| 2.6 | HyperfiniteLengthCategoriesPartVI §4.13 | accepted design on the board | yes | CN inequality, quadGap (sides minus diagonals), excess, Rect, tapes, menus |
| 2.6 | HyperfiniteLengthCategoriesPartII §4.12 | accepted design on the board | yes | small types; residue sums and averages, reindexing |
| 2.6 | HyperfiniteLengthCategories §2.5 | accepted design on the board | yes | transfer and the quotation ★ |
| 2.6 | HyperfiniteLengthCategories §3.6 | accepted design on the board | yes | internal maps, predicates and finiteness |
| 2.6 | ExtractionOfGaussianFlagsPartIII §2.17 | accepted design on the board | yes | cubes, focused, local, μ, the five raw clauses; (c) the raw cube theorem |
| 2.6 | SamplingFromExpandingNets §1.2 | head of its open pull request | yes | (a) balanced maps |
| 2.7 | ExtractionOfGaussianFlagsPartIII §1.1 | accepted design on the board | yes | (a) types with air; (b) Col, Row with 2^60·cols^15 rows, vertices |
| 2.7 | ExtractionOfGaussianFlagsPartIII §1.8 | accepted design on the board | yes | files |
| 2.7 | ExtractionOfGaussianFlagsPartIII §2.11 | accepted design on the board | yes | the deck Col[0, short) |
| 2.7 | ExtractionOfGaussianFlagsPartIII §2.17 | accepted design on the board | yes | cubes, focused, local, μ, the five raw clauses; (c) the raw cube theorem |
| 2.7 | ExtractionOfGaussianFlags §2.4 | accepted design on the board | yes | stacks; (b): closed under injections, surjections, sectors, powers and products over types small at ledgerD and at G |
| 3.8 | HyperfiniteLengthCategoriesPartVI §4.13 | accepted design on the board | yes | CN inequality, quadGap (sides minus diagonals), excess, Rect, tapes, menus |
| 3.8 | HyperfiniteLengthCategoriesPartIV §2.7 | accepted design on the board | yes | tr, over and d₁ |
| 3.8 | HyperfiniteLengthCategoriesPartIV §3.11 | accepted design on the board | yes | (c): a box c gives d₁(X, 0) ≤ res(c)·dim V |
| 3.8 | HyperfiniteLengthCategoriesPartII §1.2 | accepted design on the board | yes | moderate and tiny elements and their closure laws |
| 3.8 | HyperfiniteLengthCategoriesPartII §2.6 | accepted design on the board | yes | val an ordered-field embedding; the laws of res |
| 3.8 | HyperfiniteLengthCategoriesPartII §5.14 | accepted design on the board | yes | Q_i, QS_i, Slack_i and their gaps |
| 3.9 | HyperfiniteLengthCategoriesPartVI §4.11 | accepted design on the board | yes | pi of flags; d², tail² and pair of products are residue sums |
| 3.9 | HyperfiniteLengthCategoriesPartVI §4.13 | accepted design on the board | yes | CN inequality, quadGap (sides minus diagonals), excess, Rect, tapes, menus |
| 3.9 | HyperfiniteLengthCategoriesPartVI §4.15 | accepted design on the board | yes | (b) Σ excess of slices ≤ excess; (c) loss and the edge bound; (d) the bound with charges |
| 3.9 | HyperfiniteLengthCategoriesPartVI §4.16 | accepted design on the board | yes | (a) trim of a slice within center ± h; (c) the moment estimate |
| 3.9 | HyperfiniteLengthCategoriesPartIV §1.4 | accepted design on the board | yes | (d): +, shift, scale, clamp and their cuts |
| 3.9 | HyperfiniteLengthCategoriesPartIII §4.17 | accepted design on the board | yes | dim ΠU = Σ dim U_i |
| 3.9 | ExtractionOfGaussianFlags §2.4 | accepted design on the board | yes | stacks; (b): closed under injections, surjections, sectors, powers and products over types small at ledgerD and at G |
| 4.11 | HyperfiniteLengthCategoriesPartIII §3.9 | accepted design on the board | yes | Sub V, ⊓ and ⊔ zonewise, dim with (V1), D(U, V) = dim U − dim(U ⊓ V) |
| 4.11 | HyperfiniteLengthCategoriesPartIII §3.13 | accepted design on the board | yes | injective and surjective maps, rank f = dim X for injective f |
| 4.11 | HyperfiniteLengthCategoriesPartIII §3.14 | accepted design on the board | yes | (a) subobjects and quotients as objects; (b) leakage of subobjects |
| 4.11 | HyperfiniteLengthCategoriesPartIII §4.15 | accepted design on the board | yes | products of objects, maps and subobjects |
| 4.11 | ExtractionOfGaussianFlags §2.4 | accepted design on the board | yes | stacks; (b): closed under injections, surjections, sectors, powers and products over types small at ledgerD and at G |
| 4.11 | ProjectiveConfigurationTheorems §1.4 | this package's unit for that roadmap | yes | both inclusions under closure and halving; recomputed |
| 4.12 | HyperfiniteLengthCategoriesPartIV §1.2 | accepted design on the board | yes | flags, cuts, within [a, b], boxes |
| 4.12 | HyperfiniteLengthCategoriesPartIV §1.4 | accepted design on the board | yes | (d): +, shift, scale, clamp and their cuts |
| 4.12 | HyperfiniteLengthCategoriesPartIV §3.9 | accepted design on the board | yes | a joint frame of two flags with codes x, y and x + y ordered |
| 4.12 | HyperfiniteLengthCategoriesPartIII §2.8 | accepted design on the board | yes | (a)–(b): leakage ≥ 0, triangle inequality, joins and meets |
| 4.12 | HyperfiniteLengthCategoriesPartIII §3.9 | accepted design on the board | yes | Sub V, ⊓ and ⊔ zonewise, dim with (V1), D(U, V) = dim U − dim(U ⊓ V) |
| 4.12 | HyperfiniteLengthCategoriesPartIII §3.14 | accepted design on the board | yes | (a) subobjects and quotients as objects; (b) leakage of subobjects |
| 4.12 | HyperfiniteLengthCategoriesPartII §1.2 | accepted design on the board | yes | moderate and tiny elements and their closure laws |
| 4.12 | HyperfiniteLengthCategoriesPartII §2.6 | accepted design on the board | yes | val an ordered-field embedding; the laws of res |
| 4.12 | HyperfiniteLengthCategoriesPartII §4.12 | accepted design on the board | yes | small types; residue sums and averages, reindexing |
| 4.13 | HyperfiniteLengthCategoriesPartVI §4.13 | accepted design on the board | yes | CN inequality, quadGap (sides minus diagonals), excess, Rect, tapes, menus |
| 4.13 | HyperfiniteLengthCategories §2.5 | accepted design on the board | yes | transfer and the quotation ★ |
| 4.13 | HyperfiniteLengthCategories §3.7 | accepted design on the board | yes | (a): ℝˢ is a linearly ordered field |
| 4.14 | HyperfiniteLengthCategoriesPartVI §4.13 | accepted design on the board | yes | CN inequality, quadGap (sides minus diagonals), excess, Rect, tapes, menus |
| 4.14 | HyperfiniteLengthCategoriesPartIV §1.4 | accepted design on the board | yes | (d): +, shift, scale, clamp and their cuts |
| 5.15 | HyperfiniteLengthCategoriesPartVI §4.13 | accepted design on the board | yes | CN inequality, quadGap (sides minus diagonals), excess, Rect, tapes, menus |
| 5.15 | HyperfiniteLengthCategoriesPartVI §4.14 | accepted design on the board | yes | sectors, obj, see; (a) dim obj(s) = dim hi − dim lo; (c) fat; (d) norm of a midpoint |
| 5.15 | HyperfiniteLengthCategoriesPartVI §4.15 | accepted design on the board | yes | (b) Σ excess of slices ≤ excess; (c) loss and the edge bound; (d) the bound with charges |
| 5.15 | HyperfiniteLengthCategoriesPartVI §4.16 | accepted design on the board | yes | (a) trim of a slice within center ± h; (c) the moment estimate |
| 5.15 | HyperfiniteLengthCategoriesPartIV §3.9 | accepted design on the board | yes | a joint frame of two flags with codes x, y and x + y ordered |
| 5.15 | HyperfiniteLengthCategories §2.5 | accepted design on the board | yes | transfer and the quotation ★ |
| 5.17 | HyperfiniteLengthCategoriesPartVI §4.11 | accepted design on the board | yes | pi of flags; d², tail² and pair of products are residue sums |
| 5.17 | HyperfiniteLengthCategoriesPartVI §4.13 | accepted design on the board | yes | CN inequality, quadGap (sides minus diagonals), excess, Rect, tapes, menus |
| 5.17 | HyperfiniteLengthCategoriesPartVI §4.14 | accepted design on the board | yes | sectors, obj, see; (a) dim obj(s) = dim hi − dim lo; (c) fat; (d) norm of a midpoint |
| 5.17 | HyperfiniteLengthCategoriesPartIII §4.17 | accepted design on the board | yes | dim ΠU = Σ dim U_i |
| 5.17 | ExtractionOfGaussianFlagsPartIII §1.1 | accepted design on the board | yes | (a) types with air; (b) Col, Row with 2^60·cols^15 rows, vertices |
| 5.17 | ExtractionOfGaussianFlagsPartIII §2.16 | accepted design on the board | yes | (a): two-sided sampling with K small at g and at G |
| 5.17 | ExtractionOfGaussianFlags §2.4 | accepted design on the board | yes | stacks; (b): closed under injections, surjections, sectors, powers and products over types small at ledgerD and at G |
| 5.18 | ExtractionOfGaussianFlagsPartIII §2.10 | accepted design on the board | yes | both mean-square inequalities |
| 5.18 | ExtractionOfGaussianFlags §2.7 | accepted design on the board | yes | (a) LocStep and the eight clauses of a located cube; (b) Produces; (f) Fields |
| 5.19 | HyperfiniteLengthCategories §2.5 | accepted design on the board | yes | transfer and the quotation ★ |
| 5.19 | ExtractionOfGaussianFlagsPartII §4.15 | accepted design on the board | yes | (c) Gossip; (d) gossip on every stack of an equipped object |
| 5.19 | ExtractionOfGaussianFlags §2.5 | accepted design on the board | yes | (b) equipment gives ledgerD ≤ G and G < H; (c) no port: dim 1, id + id injective, a clock with failed expansion |
| 5.19 | ExtractionOfGaussianFlags §2.7 | accepted design on the board | yes | (a) LocStep and the eight clauses of a located cube; (b) Produces; (f) Fields |
| 6.20 | ExtractionOfGaussianFlagsPartII §3.11 | accepted design on the board | yes | (b): Writes(O) for an equipped O |
| 6.20 | ExtractionOfGaussianFlagsPartII §4.15 | accepted design on the board | yes | (c) Gossip; (d) gossip on every stack of an equipped object |
| 6.20 | ExtractionOfGaussianFlagsPartII §5.26 | accepted design on the board | yes | (c): Carries(O, P) for an equipped O |
| 6.20 | ExtractionOfGaussianFlags §2.4 | accepted design on the board | yes | stacks; (b): closed under injections, surjections, sectors, powers and products over types small at ledgerD and at G |
| 6.20 | ExtractionOfGaussianFlags §2.5 | accepted design on the board | yes | (b) equipment gives ledgerD ≤ G and G < H; (c) no port: dim 1, id + id injective, a clock with failed expansion |
| 6.20 | ExtractionOfGaussianFlags §2.7 | accepted design on the board | yes | (a) LocStep and the eight clauses of a located cube; (b) Produces; (f) Fields |

## Checks run

Dependency check:

```
depcheck: 153 roadmaps, 809 edges, 0 problem(s)
```

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrationsPartIII (pull request 7443 at 941929c); SamplingFromExpandingNets (pull request 9158 at 095dbb5)
sections: 0 finding(s) against c7070109f2de (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Elaboration of `packages/ExtractionOfGaussianFlagsPartIV/Suggested.lean`: two warnings, both "declaration uses `sorry`" (the two theorems), nothing else. The Lean file of ProjectiveConfigurationTheorems on main with the declaration of `additions/lattice-form-of-fano.lean` appended elaborates with nine `sorry` warnings (its eight and the new one) and nothing else.

One-tactic probe on every sorried theorem: `simp`, `rfl` and `infer_instance` each fail on `exists_valuationQuotient` and on `stop_of_fano`; `first | rfl | infer_instance | simp | tauto` fails on `fano_le_of_halving`. `Trio` and `IsFormBasis` have real bodies and serve `stop_of_fano`. Nothing in the file is padding. The elaborated types (`#check @…`) carry every hypothesis of README 0.21 and 0.22; the file has no section variables.

## Duplication and ownership

- By object, in the pinned libraries: no Fano inequality for lattices in Mathlib or Tau Ceti (the matches of "fano" are other words); no modular-lattice instance on a product; `Antisymmetrization` gives the quotient type but no lattice on it; Tau Ceti's convex subgroups and their ordered quotient are cited, not restated.
- In the roadmaps: no roadmap on main or open pull request states a quotient of a lattice by a valuation modulo a convex subgroup, a stop lemma, or a lattice form of Fano's theorem; ContinuousRankLatticesAndFiltrationsPartIII §3.3 at its open head is the real case with N = 0, cited as such; HyperfiniteLengthCategoriesPartIII §0.21 says of itself that it does not cover §3.3. No declaration name of the Lean file or of the addition occurs in another roadmap's Lean file.
- The addition: ProjectiveConfigurationTheorems on main ends its Layer 1 with `### 1.3`, has no 1.4 and names none; the open pull request that carries that folder's README (pull request 6810) has no 1.4 at its head; no other package on the board adds to that roadmap. The unit has the form of 1.3 (heading, statement with its Lean name, Checks, needs line, route), cites no source and derives its statement in its route, and carries no record line.
- Overlap facts: none listed, and I found none.

Overlap check: read SamplingFromExpandingNetsPartII, SamplingFromExpandingNets, ObstructionToMixing, GlobalAndLocalRegisters, RestrictionSpacesOfStations; nothing shared (the marks of SamplingFromExpandingNets §2.12 and the boards of ObstructionToMixing are other objects under the same words, and the README's Conventions tell the first apart).

## Copyright, licences and scope

Source independence: 13 passages compared with 2 sources (the eight comparisons with OAI26TSF at their paragraphs; five definitions with the docstrings of OAI26lib in Reef/Surf.lean), none shared; a search for common runs of five or more words between the package and the cited pages and files returns only formulas and the paragraph titles the README cites as titles; largest share OAI26lib, 22 of 31 locators; contents compared with OAI26lib (a file tree) and with OAI26TSF §13.2.5, whose four paragraphs treat what Layers 2–5 treat in an order the needs lines force except between Layers 3 and 4, Layers 0, 1 and 6 having no counterpart: independent.

Research link: 5.19(b) and 6.20 are the first half of the extraction theorem for Gaussian flags, OAI26TSF Theorem 13.5 (OpenAI, 2026), which the README's Summary says the collection's assemblies on elliptic L-functions and Tate–Shafarevich groups use; 4.11 is a lattice form of Fano's theorem, 1.1(a) the CN inequality. Rests on the README and OAI26TSF §13.2.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published and personal mathematics for OAI26lib and OAI26TSF (openai/math at 25d68c0, unrefereed, read), which carry 5.19(b), 6.20 and the cases of 0.21, 0.22 and the lattice Fano inequality. Field: mathematics. Author names: none match. Fit: the family's planned carriers.

## Verified sound

- Sources: the fifteen sampled sections against OAI26lib at their files. I compared every declaration header of the thirty-two cached files (Grade/Pay, the thirty Reef files the cache held, Fields) and of Reef/Ex and Reef/Route, which I fetched, with the README's statements, and read in full the structures Surf, Float, Ridge, Weir, Pick, Silent, Roll, Dock and Winner, the definitions of Smooth, Loud, Ground, Near, share, echo, prize, topHit, bottomHit, Quiet, mark, Pool, braid, castForm and At, and the proofs of stop, bill_bound and Equipped.fields. Hypotheses and constants agree in all fifteen. The author flagged no locator as unverified.
- OAI26TSF locators: Theorem 13.5 on printed p. 350 (line 17455), §13.2 on p. 352 (line 17534), §13.2.5 on p. 361 (line 18018), the four paragraph titles on pp. 361, 362, 364 and 365 (lines 18019, 18069, 18136, 18203), Definition 13.11 on p. 361 (line 18026), Definition 13.13 on p. 365 (line 18214); the eight comparisons say what the text says there (the weak norm divided by r^(3/4), r columns as one unit, equal bins with a uniform offset and a midpoint concavity gap, the Serre quotient and the map (x, y, z) ↦ x + y − z, the thresholds in [c/3, 2c/3], the five-step outline).
- Suppliers: 122 citations of 54 sections resolved, each opened at the clause used (table above); CATZeroSpaces §1.1 and ProjectiveConfigurationTheorems §1.3 opened on main.
- Library names: the eleven declarations for which the contracts name a file were opened at the pins (one file wrong, C02); the other backticked library names are Mathlib's basic classes, most of them used by the Lean file, which elaborates. The four backticked names of this roadmap are declared in `Suggested.lean`.
- Headline theorems: 5.19(b) and 6.20 are not statable at the pins and the module docstring says so with the carriers they lack (I found no length category, scale or internal type in the pinned Tau Ceti); 0.21 and 0.22 are stated; the lattice form of Fano's theorem is stated in the supplier's file by the addition.
- Downstream use: 6.20 (the first half; filed text, board issue 42166, §20), 5 clauses: O equipped for P → ExtractionOfGaussianFlags §2.5(b); O without a port → §2.5(c) there; Produces(O) → 5.19(b) with Gossip from ExtractionOfGaussianFlagsPartII §4.15(d); Writes(O) → ExtractionOfGaussianFlagsPartII §3.11(b); Carries(O, P) → ExtractionOfGaussianFlagsPartII §5.26(c); ledgerD ≤ G and G ≤ H → §2.5(b).
- Downstream use: 5.19(b) (Produces), 6 clauses: a board with Surf, Smooth, Loud on a stack → 2.7(b) from ExtractionOfGaussianFlagsPartIII §2.17(c); Ground → 3.10; Two on the stack → 4.11(a); a column that is not quiet → 4.14(c); a dock → 5.16(c), 5.17(a)–(b); the located cube with rows of size ≤ rowCap → 5.18(c), 2.2(d), read against the eight clauses of ExtractionOfGaussianFlags §2.7(a).
- Downstream use: 0.21 as ExtractionOfGaussianFlagsPartV's filed text uses it (a quotient with (ii) and modularity), 3 clauses: the lattice and val → the caller; N convex → `AddSubgroup` with `Set.OrdConnected`; the quotient → `exists_valuationQuotient`; instantiated in Lean at Λ = ℤ, N = 0 with no further hypothesis.
- Principles: no shortcut, no re-planned roadmap, no upward or cyclic supply, no copied passage, no algorithm, no sorry'd data, no `set_option`; no machine path, pull-request number or process word in the files; `metadata.toml` has `core = true` (lattices and combinatorics on the way to arithmetic).
- Filed text: 24 sections compared (the scope, statuses, notation and sizes paragraphs, §§1–20 and the two additions written in the needs of §§11 and 12); departures: none. The filed "HLC-III §8" addition is followed to HyperfiniteLengthCategoriesPartIII §0.21, where the board placed that text; the filed addition to ContinuousRankLatticesAndFiltrationsPartIII is stated here as 0.21 with the sentence saying where it belongs, that roadmap being still a pull request; the filed §13(b) stays as 4.13(b) beside the general 0.22.

## Not verifiable

- The suppliers of the family (HyperfiniteLengthCategories and its Parts II, III, IV and VI, ExtractionOfGaussianFlags and its Parts II and III) exist as accepted designs on the board only; I read their sections there, and their ids may move when they are packaged.
- ExtractionOfGaussianFlagsPartV and ExtractionOfGaussianFlagsPartVI, named as consumers, are filed targets with no design; what the README says of them I could check against their filed texts only.
- The status "proved in the collection's Lean development" was checked by reading closed terms as text; nothing of OAI26lib was built.

Automatic checks set aside as false positives: the eight "found nowhere" citations of the board-only suppliers, which are on the board.

## Source issues

- none

## For the human reviewers

- Licence: `Trio` and `stop_of_fano` in `packages/ExtractionOfGaussianFlagsPartIV/Suggested.lean` follow `Trio` and `stop` of openai/math, lean/OAI/NumberTheory/EllipticRank/XTR/Reef/Trio.lean (Apache-2.0 per the manifest), generalised from ℝˢ to an ordered field.
- Licence: 0.21, 0.22 and the section added to ProjectiveConfigurationTheorems are general forms written here with their routes; OAI26lib has only their cases (Reef/Shoal.lean, Reef/Trio.lean, Reef/Two.lean) and the README cites no other source for them.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c5d8d67ff3134d7737bee26f5033736e50ffd68a", "job": "REV-PKG-ExtractionOfGaussianFlagsPartIV", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
