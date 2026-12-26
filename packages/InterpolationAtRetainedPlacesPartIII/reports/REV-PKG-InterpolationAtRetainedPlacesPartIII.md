<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46658#issuecomment-8097475008 -->
Review (claude) of 2a5be24

Verdict: accepted

**Source independence:** 21 passages compared with 3 sources (the 15 sampled statements with the library's declarations, and the comparison lines (1), (3), (5), (7), (8), (9) with the manuscripts), none shared; largest share OAI26lib, 30 of 53 source citations; contents compared with OAI26lib's folders: Layers 2, 4 and 5 hold the files of its folders Arrow, Acoustics and Gallery together with Gate/Unwrap, DeskTheory and the two own sections, Layers 1 and 3 split its folder Ambient with Dense/GridOps; the sections and their order are the filed text's and the order is that of the needs.

**Research link:** the README's Summary and OAI26TSF §§8.2 and 15.1: the target Delivered is the formal counterpart of "Interpolation at all retained places" (OpenAI, 2026, Theorem 15.1), used in that collection's formal derivations of finiteness of Tate–Shafarevich groups and of rank equal to analytic rank for elliptic curves over ℚ (OpenAI, 2026); neither preprint is refereed.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection, whose library at commit 25d68c0 carries all three headlines (`premiere`, `low_strict`, `play_active` and the operator laws, read). Field: number theory. The two manuscripts are unrefereed preprints; their author is not the pull request's.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: I found no false statement, no missing hypothesis and no departure from the filed text. The fifteen sampled targets, the three headline theorems and the two sections the package adds (2.29 and 4.28) agree with the formal library at the declarations named, with the supplier sections they cite and with the values recomputed below; `Suggested.lean` elaborates with no message and declares nothing, which is right, because no headline carrier exists at the pins. There are four small corrections and one format note, none blocking; the most consequential is that nine suppliers are cited without a section sign, so that the content repository's section check no longer reports that those roadmaps are absent.

No findings.

## C01 — Nine suppliers are cited without a section sign on the lines of needs, so the section check is silent about roadmaps that are not in the content repository

A reader of the checks' output would conclude that every supplier citation resolves; in fact 122 of them name roadmaps the content repository does not have. The Conventions say so openly (the bullet "The family's suppliers", line 32: "written as the roadmap's full name followed by the id, with the name repeated before every id and no section sign"), and the form is used on the 26 lines of needs and the five Dependencies paragraphs for HyperfiniteLengthCategories and its Parts II, III and V, InterpolationAtRetainedPlaces and its Part II, ObstructionToMixingPartII, ObstructionToMixingPartIII and SimultaneousArithmeticRealization. The house style asks for the full name and a sign. This is not the defect of a list after a bare opener: every id has its roadmap's name directly before it, the content repository's reader documents this form (`Name 1.4`) as a citation of the named roadmap, and the section check run on this README reports no cycle, which it would if, for instance, `HyperfiniteLengthCategoriesPartIII 3.12` on the line of 2.4 were read as this roadmap's own 3.12 (2.4 → 3.12 → 3.11 → 2.6 → 2.4). So no edge is false today and none will be lost when the suppliers arrive. What is lost is the report that they are missing. I resolved all of these citations by hand this round (table below).

The smallest change: when the roadmap is ported, write these citations with the sign again (`HyperfiniteLengthCategoriesPartIII §§2.4 and 3.9–3.13`), and shorten the sentence in Conventions accordingly.

## C02 — The page range of OAI26TSF §8.2.6 is one page too long

A reader who opens p. 183 for the wide-output argument finds another subsection. In the comparison line (7) (line 863), in the Locators of 4.14 (line 487), in the References (line 987) and in the manifest, §8.2.6 is given as pp. 180–183. In the text, §8.2.6 opens on p. 180 (OAI26TSF line 8927) and §8.2.7 opens on p. 182 (OAI26TSF line 9027); the unramified prime, the prime number theorem and the Chebotarev step that the comparison describes are all on p. 181 (OAI26TSF lines 8969–8996). Write "§8.2.6 (pp. 180–182)" in the four places.

## C03 — "Never as inputs of a route" does not describe the T2 routes

In Conventions, "Sources and statuses" (line 33) says of the two manuscripts and the library that "they serve as comparisons and locators, never as inputs of a route". The next line defines T2 as a route that "names the library's steps in order with what each takes, the side conditions on scales being the library's", and the T2 routes do defer to it: 1.2(d) ("the moderateness of rolls is the library's scale tactic"), 4.18(b) ("the library's arithmetic of the print"), 4.19(b) ("the library's scale tactic"). An implementer reading line 33 alone would expect every route to be complete without the library. Say "never as inputs of a T1 route", or drop the clause; the definition of T2 already says what a T2 route takes from the library.

## C04 — Several Checks use supplier sections that their lines of needs do not list

A scheduler reading the lines of needs would not know that these Checks wait on those sections. The Check of 1.2 uses HyperfiniteLengthCategoriesPartIII §§2.22(c) and 4.17(c) and RestrictionSpacesOfStationsPartII §3.8; the Checks of 2.3 and 2.29 use HyperfiniteLengthCategoriesPartIII §2.22(c) (and §3.23 in 2.29); the Check of 2.7 uses HyperfiniteLengthCategoriesPartIII §3.13(a); the Check of 2.10 uses InterpolationAtRetainedPlacesPartII §1.2(a); the Check of 5.21 uses InterpolationAtRetainedPlacesPartII §1.7(c). None of these is on the line of needs of its section (lines 109, 165, 265, 330, 350 and 715). Add each with the mark "(for the Checks only)", as HyperfiniteLengthCategoriesPartIII does on its own lines.

## N01 — Two letters stand for two things in one sentence

In 4.28 (line 643) "b = (a, b) a band" uses b for the band and for its right end, and a is then also the element of α in (c); in 2.4(c) (line 184) U is first a subobject of X and then the source of the injection i : U → V. Writing the band as β = (a, b) and the injection as i : W → X would remove both.

## Adversarial table

Values are mine, recomputed from the statements and the cited sections.

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a) table, Check "table of i" | K = ℚ(i), b = (1, i), L a point | i·1 = i ↦ column (0, 1); i·i = −1 ↦ column (−1, 0); table(i) = [[0, −1], [1, 0]]; square = −1 = table(−1). Mathlib `Algebra.leftMulMatrix_eq_repr_mul`: entry (i, j) = repr(x·b_j)_i | agrees | none |
| 1.1 identities need integrality | ℚ, A = B = 1/2 | act(1/2) = 0, table(1/2) = 0; table(A + B) = table(1) = 1 ≠ 0; table(2·1/2) = 1 ≠ table(2)·table(1/2) = 0 | hypothesis needed, as stated | none |
| 2.3(a) answer ∈ Y | general query | element (0, 0, (i, ai), (j, bj), (k, ck), (l, dl)) with i = z₁₁, j = z₁₂, k = z₂₁ + ac(ai), l = z₂₂ + bj has syndrome (i, j, k − ac(ai), l − bj) = z; (0, y, 0, 0, 0, 0) has syndrome 0 and answer y, so Y ≤ vert R; dim vert R = dim R − 4·dim V ≤ dim Y | holds | none |
| 2.3(b) add, shift, square | x = (p, ap) | add: (0, ap + bp − cp); shift: (0, s(ap) − b(tp)); square: (0, c(ap) − d(bp)) | identities follow | none |
| 2.3 Check on a line | V = K, a = b = id, c = 0 | report (i − x, j − x, k − x, l − j, y, y + i + j) on a 6-dimensional source; kernel {x = i = j = k = l, y = 0, 2x = 0}: 0 in characteristic ≠ 2 (image 6 > 5), a line over 𝔽₂ (image 5 ≤ 5, and c = 0 = a + b there) | both directions agree | none |
| 2.3(e) | a = 0 | snd(graph 0) = ⊥; hypothesis dim V ≤ e; dim ker 0 = dim V | sharp | none |
| 2.4(a) links | f = 0, a = 0, b = id on K; g = 0 | 0∘a = b∘0; (0 × 0)(graph 0) = ⊥ ≠ graph id; with g = 0 the cancellation clause would make every f a link | surjectivity and injectivity needed, as stated | none |
| 2.4(b) kernel of many(a) | I empty; I a point | 0 = res(0)·dim ker a; dim ker a = 1·dim ker a | holds | none |
| 2.7(b) | tol = 0; tol = 1 | dim ker ≤ 0, so injective; dim ker ≤ dim hall, no content; library `play_active` has 0 ≤ tol and Mod tol | agrees | none |
| 2.8 constant of the echo | — | library `fee_echo`: fee ≤ 4·volume + pulse + e; RankEcho: 4·dim V + dim Y; dim hall = res(volume) | constants match | none |
| 2.9 Check at zero tables | a = b = c = d = 0 | agree, apart vacuous; cover vacuous at c = 0; 0 satisfies Missing; play(0) = 0 | consistent | none |
| 2.29 graph criterion | X = Y = K: K × K; 0 × K; diagonal; X = 0 | dim 2 > 1, not a graph; dim R = 1 ≤ 1 but dim dom = 0 < 1, not a graph; dim 1, dom K, the identity; X = 0 forces R = ⊥, the zero map | both hypotheses needed; holds | none |
| 3.11(f) Delivered | quantifier order | library: ∃ K0, 10^12 ≤ K0 ∧ ∀ s, s.K0 = ★K0 → (internal i² = −1) → ∃ z b, sound = s ∧ Premiere ∧ Gauges(plates mid big) | same statement | none |
| 3.12(c) premiere | P ≡ false | Virtuosity(false) holds vacuously; Choreography(false) asks a program with P over every scenery with Premises, false once one exists | not vacuous | none |
| 4.13 dial inequalities | N = 10^6; ε = e^(−N³) without the log bound | (d): N³ ≤ n/(2N^10) needs n ≥ 2·10^78 ≤ N^10000; 2nN^(−98) ≤ n/(2N^10) since 4 ≤ N^88; (e) fails without the bound: ε^103 = e^(−103N³) < 100·e^(−N²); from the dial of the supplier: ε ≤ s^(10^14) ≤ s^(10^6), N ≥ d^10000 ≥ 10^6 | holds; hypothesis used | none |
| 4.14 strict bound, worked value | ℚ, one entry of order 26 on (1, 2), η = 1/32, B = 0, w = 10 | breadth = 26, ℓ = 26·log 2 = 18.02183; 26/32 = 0.8125; ℓ·η = 0.56318; 17 ≤ 18.02; η²/(1 + η²) = 1/1025; bound 102500·e^(−10) = 4.65349; harvest 100·log(48.02183) = 387.17 | as stated | none |
| 4.14 at η = 1/4 | w = 10 | ℓ ≤ 4 against ℓ ≥ 17: no family; in general B + 7 + w ≤ ℓ forces ℓ ≥ 8, η ≤ 1/8 | statement true, empty at η = 1/4 | none |
| 4.14 route, step 2 and step 5 | — | a·μ_tube = e^(−t)(e^t − e^t/(1 + η²)) = η²/(1 + η²) ≤ 1; wt_K ≤ 1; (ℓ − 6 − B − w) ≥ 1; d·e_y ≤ ht_y and ht_y − ht_x + d(e_x − e_y) ≤ #J·100e^(−w)/a give d·e_x ≤ ht_x + #J·100e^(−w)/a | route closes | none |
| 4.15 core | band (1, 2), trim 0.1; band (1, 1.2) | core (1.105171, 1.809675), ℓ = 0.493147 = log 2 − 0.2; log 1.2 = 0.182322 < 0.2, not ringed | as stated | none |
| 4.15(b)–(c) | — | Σ_ringed t(ℓ − 2trim) ≥ Σ tℓ − #I·N·2trim ≥ x − 2N²trim; B + 7 + N² ≤ N + 7 + N² + nx − n·fold ≤ nx − 2nN²trim by 4.13(d); wt_K·H ≤ #L·ε^101, so H ≤ rods·ε^101 | holds | none |
| 4.16 Check, one slot | shard one | rows = Fin 2N, ω(c) = (1/2N)·Σ_rows mass; attendance = 2N·ω(c); E(one) = n·2N·rods·ω(c) = attendance·rods·n | as stated | none |
| 4.17 Checks | ℤ/4; Within(0, ·) | valMinAbs: 0, 1, 2, −1; 1 + 1 = 2 ≤ e but > 1 | as stated | none |
| 4.18(d) peak | pad = 1, x_0 = 0 | 0 + 2/n + 1/n = 3/n; in general Σ_j(x_j + 2/n) + 1/n | as stated | none |
| 4.28(b) floor | η = 1/4, ℓ = breadth = 4; general | bill = 1.1875; bill·(ℓ − 6) = −2.375 < 0; for ℓ ≥ 6: (1 + η)(ℓ − 6) ≤ ℓ − 5 < ℓ − 4 ≤ ℓ − 4η·breadth; for ℓ < 6: bill·(ℓ − 6) ≤ ℓ − 6; tube denominator b + (b − a)/(2η) = e^(−t)(1 + η² + η/2) | strict inequality holds | none |
| 4.28(b) window | prime with log a_i + 2η < log p − t ≤ log b_i − 2η | lower end log p − t − η > log a_i; upper end + η² + η < log b_i since η² < η | band contains the expanded tube | none |
| 4.28(c) move | h = B, β = w in the sensor clause | (B + w)/a − wt_K·Σ r_v ≤ (B + w)/a − r ≤ −d, times e_y′ − e_y″ ≥ 0; library `Offer.move`, `Offer.collection` give the same four bounds with #J | holds | none |
| 5.23(b) Tapped | U = ⊥; f = 0, U ≠ ⊥ | dim 0 = 0; some spool is nonzero on U, and g∘0 = 0, so Tapped fails | as stated | none |
| 5.25 Check, quota | — | library: Quota = HFin(EjN 14), so the internal cardinality is Ej_14 | as stated | none |

## Supplier citations

Depending roadmaps were read at their open heads (RestrictionSpacesOfStations and its Parts II, III and VI, GlobalAndLocalRegisters, SimultaneousFeasibilityOfPrices, PressureLawsAndTaggedPackets and its Parts III and IV, ActivationOfProjectedProductsPartII), in their accepted designs on the board (the eight others in the merge order), and, for SimultaneousArithmeticRealization, in its filed text. Every cited id is a heading of the cited text; "read" names the sections whose statements I read in full, and for the others I checked the title and that the notions used here occur in the section.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RestrictionSpacesOfStationsPartIII §2.7 | open head | yes | title and notions checked |
| 1.1 | RestrictionSpacesOfStationsPartII §§1.2, 1.3 | open head | yes | read: 1.2; others by title and notions |
| 1.1 | RestrictionSpacesOfStations §§1.4, 1.7, 1.21 | open head | yes | title and notions checked |
| 1.1 | HyperfiniteLengthCategories §2.5 | board design | yes | title and notions checked |
| 1.2 | InterpolationAtRetainedPlacesPartII §§1.1, 1.6, 1.8 | board design | yes | title and notions checked |
| 1.2 | RestrictionSpacesOfStationsPartIII §§2.7, 2.12 | open head | yes | title and notions checked |
| 1.2 | RestrictionSpacesOfStationsPartII §1.4 | open head | yes | title and notions checked |
| 1.2 | HyperfiniteLengthCategoriesPartII §5.14 | board design | yes | title and notions checked |
| 1.2 | RestrictionSpacesOfStations §5.17 | open head | yes | title and notions checked |
| 1.2 | HyperfiniteLengthCategories §4.12 | board design | yes | title and notions checked |
| 1.2 | GlobalAndLocalRegisters §§2.5, 4.12, 5.13, 5.15 | open head | yes | read: 5.13, 5.15; others by title and notions |
| 2.3 | HyperfiniteLengthCategoriesPartIII §§2.4, 3.9, 3.10, 3.11, 3.12, 3.13 | board design | yes | read: 3.9, 3.10, 3.11, 3.12, 3.13; others by title and notions |
| 2.3 | RestrictionSpacesOfStations §3.13 | open head | yes | title and notions checked |
| 2.4 | HyperfiniteLengthCategoriesPartIII §§3.12, 3.13, 4.15, 4.17 | board design | yes | read: 3.12, 3.13, 4.17; others by title and notions |
| 2.4 | RestrictionSpacesOfStations §3.13 | open head | yes | title and notions checked |
| 2.4 | ObstructionToMixingPartII §1.1 | board design | yes | title and notions checked |
| 2.5 | InterpolationAtRetainedPlacesPartII §§1.3, 1.7 | board design | yes | read: 1.7; others by title and notions |
| 2.5 | HyperfiniteLengthCategoriesPartII §2.6 | board design | yes | title and notions checked |
| 2.5 | SimultaneousArithmeticRealization §§2.7, 3.13, 3.14, 3.15 | filed text only (board issue 41546); no design | yes | read: 2.7, 3.15; others by title and notions |
| 2.5 | SimultaneousFeasibilityOfPrices §1.7 | open head | yes | title and notions checked |
| 2.5 | GlobalAndLocalRegisters §§2.6, 3.10, 5.13 | open head | yes | read: 5.13; others by title and notions |
| 2.6 | InterpolationAtRetainedPlacesPartII §§1.5, 1.6, 1.7 | board design | yes | read: 1.7; others by title and notions |
| 2.6 | HyperfiniteLengthCategoriesPartIII §§3.9, 3.13, 4.17 | board design | yes | read: 3.9, 3.13, 4.17 |
| 2.6 | HyperfiniteLengthCategoriesPartII §2.6 | board design | yes | title and notions checked |
| 2.6 | RestrictionSpacesOfStations §§3.13, 5.17 | open head | yes | title and notions checked |
| 2.6 | GlobalAndLocalRegisters §5.13 | open head | yes | read: 5.13 |
| 2.7 | InterpolationAtRetainedPlacesPartII §1.7 | board design | yes | read: 1.7 |
| 2.7 | SimultaneousArithmeticRealization §§1.2, 3.15 | filed text only (board issue 41546); no design | yes | read: 1.2, 3.15 |
| 2.8 | SimultaneousArithmeticRealization §3.14 | filed text only (board issue 41546); no design | yes | title and notions checked |
| 2.8 | GlobalAndLocalRegisters §5.13 | open head | yes | read: 5.13 |
| 2.9 | InterpolationAtRetainedPlacesPartII §§1.6, 1.7 | board design | yes | read: 1.7; others by title and notions |
| 2.9 | SimultaneousArithmeticRealization §§1.2, 3.14, 3.15 | filed text only (board issue 41546); no design | yes | read: 1.2, 3.15; others by title and notions |
| 2.9 | RestrictionSpacesOfStations §3.13 | open head | yes | title and notions checked |
| 2.10 | InterpolationAtRetainedPlacesPartII §§1.6, 1.7 | board design | yes | read: 1.7; others by title and notions |
| 2.10 | HyperfiniteLengthCategoriesPartIII §4.17 | board design | yes | read: 4.17 |
| 2.10 | ObstructionToMixingPartII §1.1 | board design | yes | title and notions checked |
| 2.29 | HyperfiniteLengthCategoriesPartIII §§3.9, 3.11, 3.12 | board design | yes | read: 3.9, 3.11, 3.12 |
| 3.11 | InterpolationAtRetainedPlacesPartII §§1.1, 1.6, 1.7, 1.8, 1.9 | board design | yes | read: 1.7; others by title and notions |
| 3.11 | RestrictionSpacesOfStationsPartIII §§2.7, 2.8, 2.9, 2.12 | open head | yes | title and notions checked |
| 3.11 | RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.4, 2.7, 3.16, 4.18, 5.19 | open head | yes | read: 1.2; others by title and notions |
| 3.11 | HyperfiniteLengthCategories §3.6 | board design | yes | title and notions checked |
| 3.11 | ObstructionToMixingPartIII §6.21 | board design | yes | read: 6.21 |
| 3.12 | InterpolationAtRetainedPlacesPartII §§1.4, 1.8, 2.13, 2.14, 2.15, 3.19 | board design | yes | read: 2.13, 2.15, 3.19; others by title and notions |
| 3.12 | PressureLawsAndTaggedPacketsPartIII §4.9 | open head | yes | read: 4.9 |
| 3.12 | SimultaneousArithmeticRealization §§3.15, 4.16, 4.17 | filed text only (board issue 41546); no design | yes | read: 3.15, 4.16, 4.17 |
| 3.12 | HyperfiniteLengthCategoriesPartV §1.2 | board design | yes | read: 1.2 |
| 3.12 | PressureLawsAndTaggedPackets §2.1 | open head | yes | title and notions checked |
| 3.12 | HyperfiniteLengthCategories §2.5 | board design | yes | title and notions checked |
| 3.12 | ObstructionToMixingPartIII §6.21 | board design | yes | read: 6.21 |
| 3.12 | GlobalAndLocalRegisters §5.15 | open head | yes | read: 5.15 |
| 4.13 | SimultaneousArithmeticRealization §2.7 | filed text only (board issue 41546); no design | yes | read: 2.7 |
| 4.14 | PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8, 4.9 | open head | yes | read: 3.8, 4.9; others by title and notions |
| 4.14 | PressureLawsAndTaggedPacketsPartIV §3.6 | open head | yes | read: 3.6 |
| 4.14 | PressureLawsAndTaggedPackets §§1.6, 1.7, 1.8, 1.9, 2.1, 2.3, 2.5, 2.6 | open head | yes | read: 2.3, 2.5, 2.6; others by title and notions |
| 4.15 | InterpolationAtRetainedPlacesPartII §1.2 | board design | yes | title and notions checked |
| 4.15 | InterpolationAtRetainedPlaces §§1.3, 2.9 | board design | yes | read: 1.3, 2.9 |
| 4.15 | PressureLawsAndTaggedPackets §2.6 | open head | yes | read: 2.6 |
| 4.15 | RestrictionSpacesOfStations §1.6 | open head | yes | title and notions checked |
| 4.16 | InterpolationAtRetainedPlacesPartII §1.2 | board design | yes | title and notions checked |
| 4.16 | SimultaneousArithmeticRealization §§2.8, 2.9, 2.10 | filed text only (board issue 41546); no design | yes | read: 2.8, 2.9, 2.10 |
| 4.16 | InterpolationAtRetainedPlaces §2.6 | board design | yes | read: 2.6 |
| 4.16 | PressureLawsAndTaggedPackets §1.8 | open head | yes | title and notions checked |
| 4.17 | InterpolationAtRetainedPlacesPartII §§1.6, 3.16 | board design | yes | title and notions checked |
| 4.17 | ActivationOfProjectedProductsPartII §§1.2, 1.3 | open head | yes | title and notions checked |
| 4.17 | PressureLawsAndTaggedPacketsPartIII §3.8 | open head | yes | read: 3.8 |
| 4.17 | SimultaneousArithmeticRealization §3.13 | filed text only (board issue 41546); no design | yes | title and notions checked |
| 4.17 | InterpolationAtRetainedPlaces §§1.1, 1.3, 1.4, 2.7 | board design | yes | read: 1.3; others by title and notions |
| 4.17 | PressureLawsAndTaggedPackets §2.5 | open head | yes | read: 2.5 |
| 4.18 | InterpolationAtRetainedPlacesPartII §§3.16, 3.17 | board design | yes | title and notions checked |
| 4.18 | SimultaneousArithmeticRealization §3.13 | filed text only (board issue 41546); no design | yes | title and notions checked |
| 4.18 | InterpolationAtRetainedPlaces §§1.1, 1.4, 2.6 | board design | yes | read: 2.6; others by title and notions |
| 4.18 | PressureLawsAndTaggedPackets §§2.3, 2.5 | open head | yes | read: 2.3, 2.5 |
| 4.19 | InterpolationAtRetainedPlacesPartII §§5.28, 5.29, 5.30, 5.33, 5.34 | board design | yes | title and notions checked |
| 4.28 | PressureLawsAndTaggedPacketsPartIII §3.7 | open head | yes | title and notions checked |
| 4.28 | PressureLawsAndTaggedPacketsPartIV §§3.4, 3.6 | open head | yes | read: 3.4, 3.6 |
| 4.28 | PressureLawsAndTaggedPackets §§1.5, 1.9, 2.1, 2.5, 2.6 | open head | yes | read: 2.5, 2.6; others by title and notions |
| 5.20 | InterpolationAtRetainedPlacesPartII §1.6 | board design | yes | title and notions checked |
| 5.20 | SimultaneousArithmeticRealization §§2.8, 3.13, 3.15 | filed text only (board issue 41546); no design | yes | read: 2.8, 3.15; others by title and notions |
| 5.20 | GlobalAndLocalRegisters §3.9 | open head | yes | title and notions checked |
| 5.21 | InterpolationAtRetainedPlacesPartII §§1.8, 5.29 | board design | yes | title and notions checked |
| 5.21 | InterpolationAtRetainedPlaces §6.21 | board design | yes | title and notions checked |
| 5.21 | HyperfiniteLengthCategories §2.5 | board design | yes | title and notions checked |
| 5.21 | GlobalAndLocalRegisters §§3.7, 3.9, 5.13 | open head | yes | read: 5.13; others by title and notions |
| 5.22 | HyperfiniteLengthCategoriesPartII §1.2 | board design | yes | title and notions checked |
| 5.22 | SimultaneousArithmeticRealization §§2.9, 3.13 | filed text only (board issue 41546); no design | yes | read: 2.9; others by title and notions |
| 5.22 | GlobalAndLocalRegisters §§2.5, 2.6, 5.13 | open head | yes | read: 5.13; others by title and notions |
| 5.23 | HyperfiniteLengthCategoriesPartIII §2.7 | board design | yes | title and notions checked |
| 5.23 | RestrictionSpacesOfStations §§5.17, 5.18 | open head | yes | title and notions checked |
| 5.24 | InterpolationAtRetainedPlacesPartII §§1.1, 1.2, 1.8, 1.9, 3.17, 5.28, 5.29, 5.33, 5.34 | board design | yes | title and notions checked |
| 5.24 | PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8 | open head | yes | read: 3.8; others by title and notions |
| 5.24 | RestrictionSpacesOfStationsPartII §§1.4, 3.8 | open head | yes | title and notions checked |
| 5.24 | HyperfiniteLengthCategoriesPartII §2.6 | board design | yes | title and notions checked |
| 5.24 | RestrictionSpacesOfStations §5.17 | open head | yes | title and notions checked |
| 5.24 | GlobalAndLocalRegisters §5.13 | open head | yes | read: 5.13 |
| 5.25 | InterpolationAtRetainedPlacesPartII §§5.28, 5.29, 5.32, 5.33, 5.34 | board design | yes | title and notions checked |
| 5.25 | PressureLawsAndTaggedPacketsPartIII §3.8 | open head | yes | read: 3.8 |
| 5.25 | RestrictionSpacesOfStationsPartIII §§2.8, 2.9 | open head | yes | title and notions checked |
| 5.25 | RestrictionSpacesOfStationsPartII §§3.8, 3.9, 3.13, 5.19 | open head | yes | title and notions checked |
| 5.26 | InterpolationAtRetainedPlacesPartII §§2.15, 5.28 | board design | yes | read: 2.15; others by title and notions |
| 5.26 | PressureLawsAndTaggedPacketsPartIII §§3.8, 4.9 | open head | yes | read: 3.8, 4.9 |
| 5.26 | RestrictionSpacesOfStationsPartVI §§1.1, 1.2, 1.4 | open head | yes | read: 1.2, 1.4; others by title and notions |
| 5.26 | PressureLawsAndTaggedPackets §2.1 | open head | yes | title and notions checked |

Mathlib at the pin, opened: `LinearMap.toMatrix'` and `Algebra.leftMulMatrix`, `Algebra.leftMulMatrix_mulVec_repr` (Mathlib/LinearAlgebra/Matrix/ToLin.lean), `AlgHom.mapMatrix` (Mathlib/Data/Matrix/Basic.lean), `Matrix.compAlgEquiv` (Mathlib/Data/Matrix/Composition.lean), `convexHull_min` (Mathlib/Analysis/Convex/Hull.lean), `ge_of_tendsto` (Mathlib/Topology/Order/OrderClosed.lean, the dual of `le_of_tendsto`), `Real.tendsto_exp_atTop` (Mathlib/Analysis/SpecialFunctions/Exp.lean), `Chebyshev.isEquivalent_theta_id` (Mathlib/NumberTheory/LSeries/WeakPNT.lean, θ ~ id at infinity), `Asymptotics.IsEquivalent.comp_tendsto` (Mathlib/Analysis/Asymptotics/AsymptoticEquivalent.lean), `NumberField.Embeddings.card` (Mathlib/NumberTheory/NumberField/InfinitePlace/Embeddings.lean), `ZMod.valMinAbs` and `ZMod.coe_valMinAbs` (Mathlib/Data/ZMod/ValMinAbs.lean). All thirteen exist with the meaning the README gives them.

## Verified sound

- **Principles.** No shortcut, no re-planned roadmap, no upward or cyclic supply, no copied passage, no algorithm, no sorry'd data, no `set_option`. The two general statements the design planned are written as sections of this roadmap, each saying where it belongs: 2.29 (beside HyperfiniteLengthCategoriesPartIII §3.11, a board design) and 4.28 (beside PressureLawsAndTaggedPacketsPartIV §3.6, an open pull request). Neither owner is on main, so this is the placement the rules ask for; `additions.json` records both, with no unit file. Neither is stated elsewhere: HyperfiniteLengthCategoriesPartIII §3.11(d) has the elementwise criterion only, and PressureLawsAndTaggedPacketsPartIV §3.6(b) has offers and moves as steps 2–4 and 7 of a route, not as clauses.
- **Sources, the sample of 15.** 1.1, 2.4, 2.7, 2.8, 2.9, 3.11, 3.12, 4.13, 4.14, 4.15, 4.16, 4.19, 4.28, 5.20 and 5.21: each statement compared with the declarations at its locator (hypotheses, instance arguments, constants, quantifier order). Beyond the sample, all 60 library files named on the Locators lines were opened and every one of the 302 names listed there is declared in the file named (three entries are phrases such as "Links and its laws", whose head name was checked). Manuscript locators: OAI26TSF Theorem 8.19 (p. 175), 15.1.1 (p. 398), Theorem 15.1 and Definition 15.2 (p. 399), 15.1.4 and Definition 15.8 (p. 401), §15.2 (p. 406); OAI26BSD Definition 3.42 and Proposition 3.43 (p. 63), Definition 3.44 (p. 68): all correct; §8.2.6 is C02. No locator was flagged by the author as unverified.
- **Duplication audit.** Searched main, the open roadmap pull requests and the board for showpieces, Delivered as a target, Virtuosity, rank queries, the dimension criterion for graphs, the strict entropy bound and offers of a rate: the only hit is the route of PressureLawsAndTaggedPacketsPartIV §3.6(b), cited by 4.28. The pinned Mathlib and Tau Ceti have none of playhouses, soundstages, showpieces, desks, PrismAPI, WAPI, signed cell tables or length categories at a scale. InterpolationAtRetainedPlacesPartV's design cites this roadmap's 3.11, 4.15 and 5.20–5.26 by these ids and defines none of them again. No open pull request changes this roadmap, drops an id it cites or adds the ids it adds.
- Overlap check: read RestrictionSpacesOfStationsPartIII, SimultaneousArithmeticRealizationPartV, GlobalAndLocalRegisters, SimultaneousArithmeticRealizationPartII and RestrictionSpacesOfStationsPartVI (the closest open roadmaps; no roadmap on main is listed as close); nothing shared: the common words (racks, albums, panels, cables, halls, booths) are other objects, as the Conventions record.
- **Supplier order.** The dependency check reports `depcheck: 157 roadmaps, 829 edges, 0 problem(s)`: no UPWARD and no CYCLE line. The section check reports citations of roadmaps not on main read at the heads of the ten open pull requests named above, and `sections: 0 finding(s)` (no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line); see C01 for what that count does not cover. By hand: the eight board-only suppliers with designs stand at lines 527–643 of the merge order, this roadmap at 644.
- **Completeness.** Every section has a line of needs, a status, locators and exact hypotheses; every layer ends with Examples and Dependencies; each Check I recomputed is true and separates a wrong variant (rows above). The order of the layers is forced where it matters (2.10 needs 1.2; 3.11 needs 1.2 and 2.6; 5.20 needs 4.17 and 5.24 needs 3.11) and the chains 2.3 → 2.7 → 2.8 → 2.9 → 2.10, 4.13 → 4.14 → … → 4.19 and 5.20 → … → 5.26 are chains of needs.
- **Lean form.** `Suggested.lean` elaborates from the content repository with no output at all (no error, no warning, not even `sorry`), since it declares nothing. One module docstring of the required form, the namespace, one Mathlib import, no `set_option`. There is no sorried theorem, so the one-tactic probe has nothing to try and nothing is padding.
- **Headline theorems.** The premiere 3.12(c) with Delivered 3.11(f); the strict entropy bound 4.14 with 4.14′; the action of the hall (2.7, 2.9, 2.10(a)). None is statable at the pins (carriers absent from both libraries, checked by search); the module docstring names all three with the carriers each lacks. The three statable items it sets aside (the table of 1.1(a), the dial inequalities, the count of embeddings) are not headlines: I agree, and stating them would be padding.
- Downstream use: the premiere (3.12(c), the statement InterpolationAtRetainedPlacesPartV applies), 9 clauses: the goal → ObstructionToMixingPartIII §6.21(d); Audience, Hospitality, Uniform → SimultaneousArithmeticRealization §§3.15(e), 4.16(a), 4.17(a) (filed text); Ready → HyperfiniteLengthCategoriesPartV §1.2(d); a delivery → GlobalAndLocalRegisters §5.15(d); Choreography → InterpolationAtRetainedPlacesPartII §3.19(c); Virtuosity → 3.12(b); Delivered → 3.11(f), with soundstages and playhouses from InterpolationAtRetainedPlacesPartII §§1.1(b) and 1.8, the veto from ObstructionToMixingPartIII §6.21(b), Gauges from RestrictionSpacesOfStationsPartII §4.18(c).
- Downstream use: the strict entropy bound (4.14), 8 clauses: Galois field and setup with Laws → PressureLawsAndTaggedPackets §§1.9 and 2.5; entries, Tagged, separated, ℓ, breadth → §2.6 there; desk and H_x → §1.9; the offer and the move → 4.28; the one-entry bound → Harvest, §2.6 there with PressureLawsAndTaggedPacketsPartIV §3.6(b); PrismAPI and WAPI → PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8 and 4.9; the prime number theorem → Mathlib `Chebyshev.isEquivalent_theta_id`.
- Downstream use: the record of the contracts (5.26(c), consumed by Parts IV and V), 4 clauses: Regatta → RestrictionSpacesOfStationsPartVI §1.4(a), which holds by its §5.31(a); Span → 5.24(c); Guard → 5.25(c); Launch → 5.26(b), with Fair (three pages and twenty fields) from RestrictionSpacesOfStationsPartVI §1.2.
- **Copyright and reuse.** The README restates definitions and statements in prose; the library's few docstrings are one-line labels and none is reproduced; the comparison lines paraphrase the manuscripts (longest shared run about eight words, in the hypothesis of the height bound of 15.1.4). No table, figure or list is taken over. `Suggested.lean` declares nothing, so no declaration can match a public formalisation.
- Filed text: 27 sections compared (and the scope, status, ownership and notation paragraphs); departures: none. Carried with a precise form or a followed citation: filed §3(d) is 2.3(d), with its general form added as 2.29; the three steps the filed route of §14 took from inside the harvest's route are the clauses of 4.28, the filed statement of §14 unchanged; the filed citation of PressureLawsAndTaggedPackets for the qualitative prime number theorem is carried as the Mathlib declaration, since that roadmap as it stands states no such section and names Mathlib as the owner; the names the Conventions list under "Words with two meanings" (RankEcho, shift, part_j, drive, lead, Within, Ledger, stall, top, carousel, attendance, peg, Bare) replace the library's where a second meaning exists, each with its library name beside it. Statuses are as filed. Beyond the filed text: the primed clauses, 2.29, 4.28(a)–(c) as statements, the Checks and worked values, and the route of 3.11(a).

Source independence: 21 passages compared with 3 sources (the 15 sampled statements with the library's declarations, and the comparison lines (1), (3), (5), (7), (8), (9) with the manuscripts), none shared; largest share OAI26lib, 30 of 53 source citations; contents compared with OAI26lib's folders: Layers 2, 4 and 5 hold the files of its folders Arrow, Acoustics and Gallery together with Gate/Unwrap, DeskTheory and the two own sections, Layers 1 and 3 split its folder Ambient with Dense/GridOps; the sections and their order are the filed text's and the order is that of the needs.

Research link: the README's Summary and OAI26TSF §§8.2 and 15.1: the target Delivered is the formal counterpart of "Interpolation at all retained places" (OpenAI, 2026, Theorem 15.1), used in that collection's formal derivations of finiteness of Tate–Shafarevich groups and of rank equal to analytic rank for elliptic curves over ℚ (OpenAI, 2026); neither preprint is refereed.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection, whose library at commit 25d68c0 carries all three headlines (`premiere`, `low_strict`, `play_active` and the operator laws, read). Field: number theory. The two manuscripts are unrefereed preprints; their author is not the pull request's.

## Not verifiable

- SimultaneousArithmeticRealization has no design: its 24 citations and the definitions of Audience, Hospitality and Uniform were checked against its filed text (board issue 41546) only. The ids follow that text's layers (§§1–6, 7–11, 12–15, 16–17), which a design may still change.
- GlobalAndLocalRegistersPartV and InterpolationAtRetainedPlacesPartIV have filed texts only; the README names them in prose for where a delivery, Span and Guard are proved, never on a line of needs, and I did not check those proofs.
- The library was read as text; nothing was built. That every theorem "has a declaration with a closed term" was checked as the presence of a proved declaration with the stated hypotheses, not by compiling.
- The section check could not be run with the nine board-only suppliers in the tree; C01 rests on its documentation of the unsigned form and on the absence of a cycle in the run made.

Automatic checks set aside as false positives: the nine citations the resolver lists as found nowhere (the board-only suppliers): eight are accepted designs in the merge order and each cited section was opened; the ninth, SimultaneousArithmeticRealization, is not set aside (see the human reviewers' section).

## Source issues

- none

## For the human reviewers

- SimultaneousArithmeticRealization has neither a design nor a line in the merge order (three design submissions on the board). This roadmap cites it 24 times and takes three of the premiere's six hypotheses from it. The design rounds settled this as an ordering decision.
- Nine suppliers are cited without a section sign (README line 32), so the content repository's section check reports nothing for them. The roadmap cannot be ported before those roadmaps reach the content repository.
- Licence: the manifest records the three sources as Apache-2.0 files in the authors' repository, machine-written and unrefereed; the filed text notes that the licence's copyright line is not filled in.
- Layers 2, 4 and 5 correspond to the library's folders Arrow, Acoustics and Gallery (README Locators lines). The filed text prescribes these sections; whether that arrangement is acceptable for a restatement of a formal development is yours to judge.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "2a5be24ee033400fc8c6c222d40f872b0b9420a2", "job": "REV-PKG-InterpolationAtRetainedPlacesPartIII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x70"} -->
