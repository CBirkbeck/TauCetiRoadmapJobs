<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44000#issuecomment-8004881559 -->
Red team round 2 pass b (claude) of f0b77b3

Verdict: accepted

**Source independence:** 12 passages compared with 3 sources (4.4(a) against Definition 3.41 and Theorem 3.43, the three-tips Check against Example 3.42, 4.4 item 9 against the paragraph before Section 3.3.2, 1.2 against ATG Definition 5.1 and Lemma 5.2, and the docstrings of `IsRichSpace`, `HasEuclideanCharts`, 3.5 (Hit), 3.9 (Ready), 3.6 and 1.6 against Rich, Flats, Hit, Ready, amplification and comparison_iff), none shared beyond single terms; largest share OAI26lib, 30 of 31 Locators lines; contents compared with OAI26RHE Sections 3.3.1–3.3.8 and the folder tree of OAI26lib: independent, the order of 3.5–3.12 being forced by the needs lines (3.7 needs 3.5 and 3.6, 3.8 needs 3.7, 3.11 needs 3.8–3.10, 3.12 needs 3.11).

**Research link:** Layers 1–4 state, as the formal library of OpenAI (2026) has them, the modular comparison of OpenAI, *Arithmetic tensor geometry* (2026), Definition 5.1, and a form of Theorem 3.43 of OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers* (2026); 1.6 is compared with Strassen's duality. Rests on the README and those sources.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the three headlines are declarations of github.com/openai/math (comparison_iff, growAxes with Rich.sub, prices), read at commit 25d68c0, which meets the tests of published mathematics, personal mathematics, importance and fit. Field: mathematics (metric geometry of tensor functionals). No cited author matches the pull request's author.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Round 2. Every round-1 remark is repaired, or was settled with a reason that holds; no repair introduced an error. The full pass was run again on the README (899 lines, 31 sections), `Suggested.lean` (38 declarations), the three CATZeroSpaces units and the filed text. No statement, route, Check, citation or Lean signature was found false or unsupported. Accepted; three small corrections and one format note, none blocking.

## Round 1: finding by finding

| round-1 remark | state at this head | witness |
| --- | --- | --- |
| pass b, F01 (P2): sites, steps, mixes, ⪯, respecting prices, modular tables and scenes with modular prices had two owners | repaired | 1.1 (line 46): "These definitions are those of PressureLawsAndTaggedPacketsPartII §1.13(a), recalled here"; 1.2 (line 76), 1.5 (line 157), 2.1(b) (line 237), 2.5 (line 317) say the same of §1.13(b)–(e); 2.4 (lines 297–299): "are those of PressureLawsAndTaggedPacketsPartII §1.1, recalled here" and "PressureLawsAndTaggedPacketsPartII §1.1 proves these laws". Scope has "Owned elsewhere and recalled here" (line 812), the contracts have a heading for that roadmap (lines 875–878), and the first Downstream bullet (line 777) now says only that §2.9 there assumes a scene with modular prices. I compared the six recalled passages with §§1.1 and 1.13 of that roadmap's design on the board, clause by clause: identical, except the finite product for `finprod` (same class, 1.1 line 53) and that §1.1(i) there has four further shift laws. §2.9 there assumes exactly §1.13(e). The `*Needs:*` lines do not name that roadmap: see C03. |
| pass a, C01: 1.6 uses ArithmeticTensorProductFormulaPartIII §10.1 without listing it | repaired | Line 188: "ArithmeticTensorProductFormulaPartIII §§8.1 and 10.1"; also line 227 and the contract, line 847. §10.1 there, step 2 of its route, applies §8.1 to "the commutative monoid of objects (tensors up to sitewise reindexing)". |
| pass a, C02 = pass b, C02: the route of 3.1 took the isometry of each line_(δ,δ′) from a section that does not state it | repaired | Line 404: "preserves distances by the distance of (a): on each closed half-line its values lie on one ray, where the distance is \|τ − τ′\|, and for τ ≥ 0 > τ′ … at distance τ + (−τ′) = \|τ − τ′\|". Recomputed: τ = 2, τ′ = −3 gives 2 + 3 = 5; τ = 0, τ′ = −1 gives 0 + 1 = 1; δ = δ′ gives 0 against 2 (the Check, line 424). |
| pass a, C03 = pass b, C01: four `*Needs:*` lines cite the new CATZeroSpaces sections by layer | settled, not re-raised | The repair's reason holds: CATZeroSpaces on main ends Layer 5 at 5.2 and Layer 6 at 6.3, so `CATZeroSpaces §6.4` on a needs line does not resolve until the units are applied; routes, statuses, Scope and contracts carry §§5.3, 6.4, 6.5. The switch belongs to the port. |
| pass b, C03: the contract listed PartII §3.4, which nothing uses | repaired | Line 838: "§3.4, clause (iii): folding, used here only through §3.5, which rests on it". PartII §3.5 at its head has `*Needs:* §§3.2, 3.3 and 3.4`. |
| pass a, N01 | repaired | Scope, line 807: "CATZeroSpacesPartII: real trees are CAT(κ) for every κ (§3.4), compared in 3.1". Its §3.4 at the open head has the bullet on trees. |
| pass a, N02 (unit 6.4 makes ContinuumRandomTrees a supplier of CATZeroSpaces) | left for the port, correctly | A unit cannot carry the supplier's list lines; see the last section. |
| pass a, N03 (a consumer earlier in the merge order) | repaired by F01 | The bullet no longer names that roadmap as a consumer of 2.1, 2.4, 2.5. |
| pass a, N04 | no change asked | See C02 for the one inaccuracy left in that paragraph. |
| pass b, N01 | repaired | `Fact (1 ≤ (2 : ℝ≥0))`, `GroveSpace`, `StarSceneSite` stand in the Layer 3 section of `Suggested.lean` (lines 291–300). |
| pass b, N02 | repaired | 3.9 `*Needs:*` (line 607) has 2.2; so has line 672. |
| pass b, N03 | repaired | 3.6 (line 529) and the docstring (lines 335–336) say the hypothesis is asked only for c > 0. I opened the library's `amplification` (OAI26lib St/Screen/Cube.lean): its hypothesis is `∀ r : ℝ`, so the statement here is the stronger one, and its proof takes the supremum over `Set.Ioi 0` only. |

No repair changed a signature; the eight theorems and thirty definitions are as in round 1 apart from docstrings and the position of three declarations.

## C01 — The route of 4.1 uses that the space of 3.12 is ℝ × T^A, which the statement of 3.12 does not say

The route of 4.1 (line 682) reads "ℝ^m × T^A is (ℝ × T^A) × ℝ^(m−1), rich by 3.12 and 3.4(ii)". The statement of 3.12 (line 656) is existential: some metric space P, a point o and a map e with P rich. Only the last sentence of its route (line 658, "The space built is ℝ × T^A") identifies P, so "T1 given 3.12" is complete from the route of 3.12 and not from its statement, and an implementer who proves 3.12 as stated cannot conclude 4.1 from it. The library's `growAxes` (OAI26lib St/Main.lean) is existential too, and `Suggested.lean` states 4.1 with the explicit product, so the stronger form is what is wanted. The smallest change: add to the statement of 3.12 the clause "one may take P = ℝ × T^A, o = (0, origins) and e(x) = (0, (x_i)_(i∈A))"; or add 3.11 to the `*Needs:*` of 4.1 and say that its route repeats the induction of 3.12. Tested on m = 1, A = ∅: P = ℝ, rich by 3.4(i).

## C02 — The Conventions say that "the other parts of the family" cite this roadmap by §1–§13; the citations in that numbering are in later roadmaps outside the family

The paragraph "Clause labels" (line 19) explains a numbering a reader will meet elsewhere, and names the wrong place to meet it. At their open heads Parts I, II, III and IX name this roadmap only as a consumer ("is to use 3.1(a), …"; "uses 2.2(c)"), with no section of it. The texts on the board that cite `ArithmeticTensorProductFormulaPartX §5`, `§4(b)`, `§12(a)` and `§12(b)` are those of the roadmaps listed under Downstream consumers (lines 777–780). Write "Later roadmaps (Downstream consumers) cite this roadmap in the numbering of its filed text, §1–§13 with lettered clauses". The correspondence table itself is right: I checked each of its fourteen entries against the filed text, board issue 40876 (for instance §8(iii) and §11(b) both land in 3.11, §9(i) in 3.8(i), §9(ii)–(iii) in 3.7, §9(iv)–(v) in 3.5).

## C03 — Six sections recall definitions of PressureLawsAndTaggedPacketsPartII and their `*Needs:*` lines do not name it

1.1, 1.2, 1.5, 2.1, 2.4 and 2.5 each say in prose whose definitions they recall, with the section, and restate them in full, so nothing is unowned and no reader is misled. But the needs lines (63, 82, 165, 245, 305, 321) and the two Dependencies paragraphs are what the merge order is built from, and they carry no edge to that roadmap, which today exists only as a design on the board, at an earlier place in the merge order. The edge cannot be written yet, because the cited roadmap is neither on main nor in an open pull request. When it is, add `PressureLawsAndTaggedPacketsPartII §1.13` to 1.1, 1.2, 1.5, 2.1 and 2.5 and `PressureLawsAndTaggedPacketsPartII §1.1` to 2.4, and both to the Dependencies paragraphs of Layers 1 and 2 (lines 227 and 392). Its design has no needs line that cites this roadmap (it says twice that this roadmap "is to cite this section"), so the edge will make no cycle.

## N01 — Five Checks use an earlier section that the `*Needs:*` line of their section does not list

The Checks of 2.1 (1.4(vi)), 3.5 (1.5(i′)), 3.11 (2.8) and 4.1 (2.8 and 1.5(i)), and the Check of 2.8 (1.5(i)). All are backward references and create no cycle; they would read "(for the Check only)" as 1.2 and 2.7 already do.

## Verified sound

Counts: 38 declarations read (8 theorems, 28 definitions and abbreviations, 2 instances), each against its elaborated signature; 4 declarations of the units read; 31 README sections and 3 units read whole; 40 locators verified (9 in OAI26RHE, 2 in ATG, 29 declaration names in 7 files of OAI26lib); 47 Checks of the README and 9 of the units evaluated; 45 supplier citations opened across 15 roadmaps (table below), 5 comparison citations opened.

**Declarations of `Suggested.lean`.** The file has no `variable` and no `include` line: every binder is in the declaration's own signature, so no section hypothesis can be lost. Sections: Conventions, Comparison, ModularPrices, Stars, Products.

| declaration | section | binders and instances | README | compared, with the instance computed |
| --- | --- | --- | --- | --- |
| `IsLayout`, `prodData`, `IsSupportedIn`, `IsPureKernel`, `IsBlockFamily`, `PriceFn`, `softMax`, `logCharge`, `IsPrice` | Conventions | `{ι X … : Type}`; `IsPrice` has `[Field K]`, `v`, `W`, `P` | Conventions | restated from PartII §§3.1–3.3; law (4) has the direction of §3.2 there (image under a kernel does not cost more). At the trivial absolute value: `logCharge 1 1 = 0`, `softMax 0` of (0, ⊥) is 0 and of the empty family ⊥ |
| `mapData`, `powData` | Conventions | `{I J X}`, `{ι X}` | Conventions | `mapData id L = L` (the infimum over a = b); `mapData f L` separates and glues when L does (glue f ∘ g); no site over b gives ⊤ |
| `HasHeight` | Comparison | `(k : ℕ) (x : ℚ)` | 1.1 | 3/4: 4·3/4 = 3, 2·3/4 = 3/2; 5: 5 ≤ 8, 5 > 4 |
| `IsPureOfHeight`, `IsMixture` | Comparison | `{ι X Y}`, L, M, k, r | 1.1 | no scalar; `m ≤ 2 ^ r`; the empty product is the kernel 1 of height 0 |
| `IsCloseToMultiple` | Comparison | `(b : ℕ) (e : ℚ)` | 1.1 | b = 1: 2.5 gives \|2.5 − 2\| = 0.5 ≤ 0.5; 0.75 gives 0.75 and 1.25 > 0.5 |
| `IsApproximatedBy`, `tensorPow`, `ModularLE` | Comparison | `[Fintype Y]` | 1.1, 1.2 | precision `c * n`, height `k * n`, rank `n / c` = ⌊n/c⌋; c ranges over `1 ≤ c`, so `n / 0` never occurs |
| `ModularLE.trans` | Comparison | `[Fintype ι] [Nonempty ι]`, `[Fintype X] [Fintype Y] [Fintype Z]`, hL hM hN | 1.3(ii) | same generality |
| `RespectsComparison` | Comparison | `[Finite ι]` | 1.5(a) | on ι = ∅ layouts have at most one point; t = 4, u = 0: c = 3, 4^n against 8^n·ℤ leaves 4^n > 8^(−n), so 4 ⋠ 0 and the zero-width price respects |
| `modularLE_iff_forall_respectsComparison` | Comparison | `[Fintype ι] [Nonempty ι]`, hL hM | 1.6(ii) | hypotheses of the library's `comparison_iff` (`[Finite S] [Nonempty S] [Finite X] [Finite Y]`, layouts bundled); t = 0: both sides hold; one site, u = 0 ≠ t: both fail |
| `PreservesComparison`, `HasModularPrice` | ModularPrices | `(I : Type) [Fintype I]`; `[PseudoMetricSpace S]` | 2.1 | `W {x, x} = W {x} = 0 = dist x x` |
| `hasModularPrice_of_finiteDimensional` | ModularPrices | `[NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]` | 2.8 | E = 0: one point, the price of 1.5(i′) |
| `tripodSet`, `TripodSpace`, `Zero` | Stars | subtype of `WithLp 1 (Fin 3 → ℝ)` | 3.1 | ‖e₁ − 2e₂‖₁ = 3, ‖e₁ − 2e₁‖₁ = 1 |
| `Fact (1 ≤ (2 : ℝ≥0))`, `GroveSpace`, `StarSceneSite` | Stars | `(I : Type)` | 3.2 | Mathlib's metric on `WithLp p (ι →₀ X)` asks `{p : ℝ≥0} [Fact (1 ≤ p)]` and its `dist_def` is (Σ d^p)^(1/p): at p = 2 this is gap^(1/2); `WithLp.prod_dist_eq_add` gives D |
| `IsRichSpace`, `HasEuclideanCharts` | Stars | `[MetricSpace P]`; `(o : P)` | 3.4 | the library's `Rich` and `Flats` have the same quantifiers (E, F of the lowest universe; g isometric, g 0 = o, both points in the range) |
| `gaussianWidth`, `cubeCorners`, `apexGain` | Stars | `[Fintype ι]`, `(c a : ℝ)` | 3.6 | n = 0: corners = {0}, gain = √(2π)·E(aξ)⁺ = a |
| `pow_card_add_one_le_sum_of_apexGain_le` | Stars | `hD : 0 < D`, `ha`, hypothesis for `0 < c` | 3.6 | I = ∅: hypothesis gain(c, D) ≤ 0 is false, so no false instance; n = 0: D ≤ Σ a_i |
| `IsRichSpace.withLp_prod_tripod` | Stars | `{o : P}`, hP, ho | 3.11 | the library's `Rich.step (rich) (fl : Flats P o) : Rich (Duo P Tripod)` |
| `isRichSpace_of_isometry`, `exists_isPrice_respectsComparison_of_isometry` | Products | `(m : ℕ) (A : Type) [Fintype A]`, `[MetricSpace Q]`, hφ | 4.1 | m = 0, A = ∅: the target is a point |
| `exists_isPrice_respectsComparison_starSceneSite` | Products | `(I : Type) (s : Finset (StarSceneSite I))` | 4.2(a′) | s = ∅ and I = ∅ are true instances (zero-width price; sites ℝ) |

Headline theorems: the duality 1.6(ii), products of lines and tripods 4.1, the star scene 4.2. All three are stated. 2.6 is named in the module docstring as not statable; I checked that the Lean file of ArithmeticTensorPricesPartII at its open head mentions dual-test prices only in its docstring. No declaration follows from the pinned libraries or from another one in one step; no `set_option`, `lemma`, sorry'd data or `True` placeholder.

**README targets (adversarial pass, values computed).**

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1 API and Checks | 3/4, 5, 1/3; b = 1 | as in the table above; 4^b > 2.5 for b ≥ 1 | hold | none |
| 1.1, finite product against `finprod` | infinitely many constant factors ≠ 1 | PartII §3.1: a layout of a finite nonempty X has support of at most log₂\|X\| sites, so factors off it are constants; then `finprod` is 1 at every argument | same class | none |
| 1.2 Remark | ε = 1/3, c = 2; c = 1 | c′ = 3: ⌊n/3⌋ ≤ n/3, 3n ≥ 2n; ε < 1/c gives εn ≤ ⌊n/c⌋ once n ≥ 1/(1/c − ε); ArithmeticTensorPrices §§3.1, 4.1 have the same height and "C for every ε, c" | both directions | none |
| 1.2 Checks | entry 1 from 0; I₂ against ⟨1⟩ | \|1 − 2^n z\| ≥ 1 > 2^(−n); flattening rank 2 > 1 | hold | none |
| 1.3(i), nonempty S | S = ∅, t = 3, u = 1 | kernels of height k on ∅ are the constant 1; c = 2: 3^n − m with m ≤ 2^⌊n/2⌋ is not within 4^(−n) of 4^n·ℤ | fails on ∅, so the hypothesis is needed | none |
| 1.3(ii) Check | first height k, second precision b | error 2^b·z times an entry with denominator 2^(kn\|S\|) lies in 2^(b − kn\|S\|)·ℤ: needs b ≥ cn + kn\|S\| | order of choices as stated | none |
| 1.4(v) paragraph | u = 0; u ≠ 0 not integral | (vi) forces t = t′ = 0; else pass to u′ by (vii) and back by 1.3(iv), (ii) | holds for every u | none |
| 1.5(i), (i′) | laws (1)–(5) at width 0; S = ∅ | 0 + 0 = 0; ⊥ + x = ⊥; a block family has x ~ x at a site of s, so supports are disjoint and soft₀ = max | a price | none |
| 1.6 route, steps 1–2 | W(S) = 0; W(S) > 0; q(x) < 2^k | P ≡ 0 on nonzero tensors; P(β) = soft_(W(S))(0, 0) = W(S) ln 2; PartIII §8.1 with b = 2^k gives κ(x^n) < 2^(kn) | as stated | none |
| 1.7(a), (b) | two sites | ArithmeticTensorPrices §9.3(b) asks at least two points and gives sum constant W(S); log₂ rank separates I₂ from ⟨1⟩: 1 > 0; ArithmeticTensorPricesPartII §5.2 lists exactly this duality as not claimed | (b) follows from 1.6(ii) | none |
| 2.1(i) and Check | f = id; I = ∅ | id_*L = L; (vi) after transport to a point | hold | none |
| 2.2 (ii)–(iii′), Check | ℓ∞: a = (0,0), b = (2,0), m = (1,1), z = (1,−1) | 4 against 1/2 + 1/2 − 1 = 0; r·P at r·W: soft_(rW)(r c) = r·soft_W(c), trivial^r = trivial | hold | none |
| 2.3, 2.7 Check | P_i = i·P | i·‖a − b‖·ln 2 → ∞ | bound needed | none |
| 2.4 (i), (ii) | t = 0; Step((p, y), (q, y)) | 0·a(v) = a(0) = 0, so 0·x = core(0); apartment of ℝ through y with points (p, v), (q, v) | hold | none |
| 2.5 Check | Y = ℝ², c ∈ {1, 2} | r = 1 and r = 1/2 for one pair; the family is closed under precomposition | a scene with no modular prices | none |
| 3.1, 3.2, 3.3 Checks | tripod distances; a gap; three tips; I = ∅ | 3, 1, 2; 1 + 1 = 2 and √2; ⟨v_r, v_s⟩ = −1 forces v₁ = v₂; gap(a(1), a(0)) = 0 ≠ 1 | hold | none |
| 3.4 Check | o = (1, 1), points (1, 2), (1, 0) | ‖v‖ = ‖w‖ = ‖v − w‖ = 2; both midpoints go to the origin, 0 against 1 | no chart through o | none |
| 3.5 | D < 0; width 0; (v) | a = 0, b ≥ max(N, 1): 0 + bD ln 2 < 0 ≤ P(cv(v)), so Hit always holds and (iv) is not contradicted; at width 0, bD ln 2 < 0 fails for D ≥ 0; A = u, B = s ∪ v gives the displayed form | consistent | none |
| 3.6 | n = 0; c = 0, n = 1, D = 1.9, a = (1, 1); n = 1 | gain = a; 1.9 ≤ 2 but 3.61 > 2; c·gain(c, 1) ≤ √(2π)·√(2/π)·E(ξ⁺)² = 1 | holds | none |
| 3.7 | ι = ∅; step 5; pillars over g′ | d(g(0), w) = a ≤ ρA; D′² − ρ²r² ≤ ρ²A²; h′(x, τ) = h((1 − τ)x* + Λ(0, x), τ) has height (r² + a²)^(1/2) since x* ⊥ Λ(0, ·) | holds | none |
| 3.8 | ρ, pillar | (d(t, z) − D)/A > 1 as A > 0; h(x, τ) = (line(τ), x) has height d(z, w_i) | 3.7(ii) applies | none |
| 3.9 | a on the wall; b on the wall | f = (a): all legs at one site, P(cv) = 0 = P(λ), Hit fails at D = 0; f = (b) with d(a, b) = 0: the same after moving the leg | readiness forces a ∈ left, b ∈ right, so "0 on together pairs, 2 at (a, b)" is consistent | none |
| 3.10 and CATZeroSpaces §5.3 | general continuous k; the ℓ¹ Check; the fold | upper bound through a zero of k on [x, y]; lower bound: (1 − t)‖x − b‖² + t‖y − b‖² ≤ (1 − t)d(fx, fb)² + t‖y − b‖²; (2, 0), (2, 1): 1 against 5, with (1, −1) kept at 2 | true for every continuous k | none |
| 3.11 route | z = (o, −H) | d(z, w_i) ≈ H − r_i < 1 + H − D for H large, as D < 1; j(0) = o puts both tips in the image of the chart | 3.8 and 3.10 apply | none |
| 3.12, 4.1, 4.2 | A = ∅; m = 0; I = ∅ | P = ℝ; a point; sites ℝ with table \|x₁ − y₁\| | hold (C01 on the route of 4.1) | none |
| 4.1 Check (four rays) | speeds in a factor | equal on the four rays (any two concatenate to a geodesic), Σ v_i² = 1; at most three directions at a point of T | no embedding | none |
| 4.3 and Check | e(i) = e(j) | G(x) = G(y) forces x = y, then tip(1) = tip(2) | injection needed | none |
| CATZeroSpaces §6.4 | four points at radius 1; tripod | sums 4, 4, 4; (p − D/2)² ≤ (p² + q²)/2 − D²/4 iff (p − D)² ≤ q²; 1 ≤ 3 | true | none |
| CATZeroSpaces §6.5 | Σ 2^(−n)e_n; one factor | tail Σ 4^(−n) → 0, limit of infinite support; I a point gives X_i | true | none |

**Supplier citations.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1, 1.3, 1.4, 2.1 | ArithmeticTensorProductFormulaPartII §3.1 | open head | yes | layouts on any set of sites, finite support for finite X, transport, pure kernels c·Π f_a, labels, wires, block families |
| 1.5, 1.6, 1.7, 2.1, 3.5, 3.7 | ArithmeticTensorProductFormulaPartII §3.2 | open head | yes | laws (1)–(5) for a nonarchimedean v; dictionary with local prices; entry-size Check |
| 1.6, 2.6 | ArithmeticTensorProductFormulaPartII §3.3 | open head | yes | crude prices of charge k with a flag |
| 1.6, 2.6, 3.5 | ArithmeticTensorProductFormulaPartII §3.5 | open head | yes | (v) for v′ with ln v′ = k ln v, which the trivial value meets; (vi) |
| 2.2 | ArithmeticTensorProductFormulaPartII §4.1 | open head | yes | pseudometric, wire value, pull-backs, r·P at r·W for v^r, extensions |
| 2.2 | ArithmeticTensorProductFormulaPartII §4.2 | open head | yes | (b), every price |
| 2.3, 3.5, 3.7 | ArithmeticTensorProductFormulaPartII §4.3 | open head | yes | (e), under the bound on pair distances |
| 3.7 | ArithmeticTensorProductFormulaPartII §4.4 | open head | yes | (d) |
| 2.2, 3.7 | ArithmeticTensorProductFormulaPartII §4.6 | open head | yes | (c), every fraction |
| 3.7 | ArithmeticTensorProductFormulaPartII §9.1 | open head | yes | (a), finite-dimensional E |
| 3.7 | ArithmeticTensorProductFormulaPartII §9.2 | open head | yes | (b), finite-dimensional E; Loft(ι) × ℝ is |
| 2.7, 2.8 | ArithmeticTensorProductFormulaPartIII §2.1 | open head | yes | flats, (F_E), (i) |
| 1.6, 3.5 | ArithmeticTensorProductFormulaPartIII §8.1 | open head | yes | p(1) = 1, p(xy) ≤ C_x p(y); κ meets both |
| 1.6 | ArithmeticTensorProductFormulaPartIII §10.1 | open head | yes | the monoid of objects, step 2 of its route |
| 2.8 | ArithmeticTensorProductFormulaPartIX §2.2 | open head | yes | (c), every k ≥ 0 |
| 3.6, 3.7 | ArithmeticTensorProductFormula §1.1 | open head | yes | w with the factor √(2π), w(∅) = 0 |
| 1.1, 1.2, 1.3 | ArithmeticTensorPrices §3.1 | main | yes | closeness with integer multiple for reals; heights |
| 1.2, 1.7 | ArithmeticTensorPrices §4.1 | main | yes | ⪯₂, at least two parties |
| 1.2, 1.7 | ArithmeticTensorPrices §4.2 | main | yes | modular prices (on nonzero 0/1 tensors); flattening ranks |
| 3.9 | ArithmeticTensorPrices §9.2 | main | yes | (c) |
| 1.6, 1.7, 3.5 | ArithmeticTensorPrices §9.3 | main | yes | (a), (b) |
| 3.7 | ArithmeticTensorPricesPartII §1.1 | open head | yes | joint convexity, nonarchimedean v |
| 1.6, 2.6, 2.7 | ArithmeticTensorPricesPartII §8.4 | open head | yes | objects; "asymptotically below" with the quantifiers 2.6 uses; over ℚ the short entries are integers of size ≤ 2^c; (a), (d) |
| 3.5 | SpectralPointsOfPlacedTensors §§7.1, 7.2, 7.3 | open head | yes | three citations; diminishing increments for nonempty I |
| 2.6 | PlanarPricesInPositiveCharacteristic §1.2 | open head | yes | API "Pull-backs and multiples", any map of sites |
| 2.4, 3.3, 4.3 | PressureLawsAndTaggedPackets §1.1 | open head | yes | scene, apartments, frames; "an apartment from a one-dimensional space" is an apartment of ℝ after a linear isometry |
| 3.1 | CATZeroSpaces Layer 6 (wedges of rays) | unit §6.4 of this package | yes | metric clause; the lines are proved in 3.1 |
| 3.2, 3.4 | CATZeroSpaces Layer 6 (finite-support ℓ² products) | unit §6.5 of this package | yes | metric; charts through the base point |
| 3.10 | CATZeroSpaces Layer 5 (rigidity across two half-spaces) | unit §5.3 of this package | yes | hypothesis supplied by 2.2(ii) |
| unit §6.4 | ContinuumRandomTrees §§1.1, 1.3 | main | yes | `IsRealTree` on a metric space; nonempty geodesic space with the four-point condition |
| unit §6.4 | CATZeroSpaces, Examples of Layer 1 | main | yes | the remark on the four-point condition |
| unit §6.5 | CATZeroSpaces §6.1 | main | yes | binary products; its ℓ¹ Check |
| units | Tau Ceti `TauCeti.IsCATZeroSpace`, `TauCeti.IsGeodesicSpace`, `TauCeti.IsGeodesicSegment.dist_sq_le` | pin | yes | in `TauCeti/Topology/MetricSpace/CATZero.lean` and `Length.lean`; CAT(0) is "geodesic and CN at every midpoint", which the routes of §6.4 and §6.5 prove |

Comparison citations opened: ArithmeticTensorPricesPartII §§5.1, 5.2; AsymptoticSpectra §1.2; ContinuumRandomTrees §1.1; CATZeroSpacesPartII §3.4; ContinuousRankLatticesAndFiltrationsPartII §6.1(a). Each says what the README reports of it.

**Supplier additions.** The three units follow the last units of their layers on main (5.2; 6.3), take the next free ids, are written as the layer's units are (heading, "Prove `name`:", "(Proved here.)", Route, Checks, needs line), carry no record line and cite no source. Their declarations stand after the supplier's file-level `open Set Metric MeasureTheory TauCeti`, which covers `Icc`, `range`, `IsCATZeroSpace`, `IsGeodesicSpace`; §6.5 asserts its structure as main's `exists_metricSpace_posDef` does. No roadmap on main or at an open head, and neither pinned library, states a wedge of rays, a finite-support ℓ² product of pointed spaces or this rigidity; Mathlib has only the one-space metric on `I →₀ X`, which §6.5 names.

**Ownership.** No Lean file on main or at an open head declares `ModularLE`, `IsRichSpace`, `TripodSpace`, `HasModularPrice`, `RespectsComparison` or `wedgeOfRays`. The change touches only the package folder and its reports.

**Direction of supply.**

```
depcheck: 99 roadmaps, 427 edges, 0 problem(s)
```

**Needs of the sections.**

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartII (#7877 at 06f62f9); ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartIII (#7833 at 23a8442); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); ArithmeticTensorProductFormulaPartIX (#8262 at 58d8df1); SpectralPointsOfPlacedTensors (#6836 at ccb2323); ArithmeticTensorProductFormula (#7719 at f8019b2)
sections: 0 finding(s) against 6d302bd62c29 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Locators.** OAI26RHE: Section 3.3, Definition 3.41, Example 3.42, Theorem 3.43 on printed p. 156 (OAI26RHE lines 8005–8029, the running head of p. 157 at line 8038); Definition 3.44 on p. 157 (line 8045); 3.45 on p. 158 (line 8136); 3.46–3.48 on p. 166 (lines 8533–8555); the proof ends before Section 3.3.8 on p. 172 (line 8847); Theorem 3.27 as 4.4 describes it (line 6342). ATG Definition 5.1 and Lemma 5.2 on p. 12 (ATG lines 577–589, running head at line 560). OAI26lib: St/Main.lean (growAxes, step, prices, star_done: `star_done : Goal := prices`, as 4.2 says); St/Growth/Fire.lean (Rich, Flats, Rich.ahead, Rich.sub, flats_inner, Flats.mul, Rich.fire); St/Growth/Step.lean (flats_tripod, down, cut, fold, unfold_dist, ready, fill, grow, Rich.step); St/Capacity/Sample.lean (Hit, hit_pull, sample); St/Clone/Compact.lean (Ready with its eight clauses, Ready.clone); St/Screen/Cube.lean (corners, gain, amplification); RC/Modular/Criterion.lean (comparison_iff).

Source independence: 12 passages compared with 3 sources (4.4(a) against Definition 3.41 and Theorem 3.43, the three-tips Check against Example 3.42, 4.4 item 9 against the paragraph before Section 3.3.2, 1.2 against ATG Definition 5.1 and Lemma 5.2, and the docstrings of `IsRichSpace`, `HasEuclideanCharts`, 3.5 (Hit), 3.9 (Ready), 3.6 and 1.6 against Rich, Flats, Hit, Ready, amplification and comparison_iff), none shared beyond single terms; largest share OAI26lib, 30 of 31 Locators lines; contents compared with OAI26RHE Sections 3.3.1–3.3.8 and the folder tree of OAI26lib: independent, the order of 3.5–3.12 being forced by the needs lines (3.7 needs 3.5 and 3.6, 3.8 needs 3.7, 3.11 needs 3.8–3.10, 3.12 needs 3.11).

Research link: Layers 1–4 state, as the formal library of OpenAI (2026) has them, the modular comparison of OpenAI, *Arithmetic tensor geometry* (2026), Definition 5.1, and a form of Theorem 3.43 of OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers* (2026); 1.6 is compared with Strassen's duality. Rests on the README and those sources.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the three headlines are declarations of github.com/openai/math (comparison_iff, growAxes with Rich.sub, prices), read at commit 25d68c0, which meets the tests of published mathematics, personal mathematics, importance and fit. Field: mathematics (metric geometry of tensor functionals). No cited author matches the pull request's author.

Filed text: 13 sections compared; departures: none (§§1, 3(a), 4(b) and 5 are carried as citations of their owner with the definitions recalled, corrected: F01 of round 1, pass b; §12(b) is kept as the case J = {0, …, 6} of the datum on a set J).

## Not verifiable

- The routes of status T2 (1.3, 1.4, 1.6, 2.6, 3.5(iv), 3.7, 3.9, 3.11) were checked for the consistency of their statements, steps and Checks and against the library's statements where I opened them; they were not proved here, and the library was read as text, not built.
- The OAI26lib files other than the seven named above were not opened in this round.
- No Lean was elaborated in this pass (read-only); the elaborated signatures supplied with the package were read, and the units' declarations were read as text against CATZeroSpaces' Lean file on main.
- PressureLawsAndTaggedPacketsPartII was read as its design on the board; it has no package and no pull request, so §§1.1, 1.13 and 2.9 are the numbers of that design.
- In OAI26RHE Theorem 3.27 the text extraction does not show whether the functionals are over ℚ or over its algebraic closure; difference 6 of 4.4 depends on it.

## Source issues

- none

## For the human reviewers

- Scope: all three sources are one unrefereed, machine-written collection (openai/math at commit 25d68c0); maintainers' decision 1 covers it. No outside source confirms the statements.
- Licence: definitions and the statement of `pow_card_add_one_le_sum_of_apexGain_le` in `Suggested.lean` have the shape and binder names of openai/math, lean/OAI/NumberTheory/RankCircuits/Modular/Comparison.lean, EllipticRank/Star/Screen/Cube.lean and Growth/Fire.lean; Apache-2.0, files without a copyright header.
- Port: the unit CATZeroSpaces §6.4 cites ContinuumRandomTrees §§1.1 and 1.3; CATZeroSpaces' supplier list and Layer 6 Dependencies need an entry for it, which a package unit cannot carry.
- Ownership: PressureLawsAndTaggedPacketsPartII exists only as a board design; this README recalls its §§1.1 and 1.13 and cannot yet name it on a needs line (C03).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f0b77b30be5f1760e379acc4118a97ef72f43a93", "job": "RT-ArithmeticTensorProductFormulaPartX~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-l"} -->
