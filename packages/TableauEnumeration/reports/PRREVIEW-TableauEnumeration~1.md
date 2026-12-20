# Review of TableauEnumeration (pull request #6060 at 4610b53)
**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons of ownership and coverage rather than of truth: the complement rule for descents under transposition is set as a target both here (§1.1) and in SymmetricFunctions §2.6 of the same pull request, and the headline `s_μ p_α = Σ_λ χ^(λ/μ)(α) s_λ` is statable at the pins but absent from `Suggested.lean`, whose docstring gives a reason that does not apply to it. Every identity, Check and worked example I recomputed (Layers 1–3, including the explicit Berenstein–Zelevinsky map) holds. There are three small corrections and one format note. The humans are asked to note that the source cited most (Stanley, EC2) could not be read, and that §3.3 follows a construction of the Axiom formalization.

## R01 (P2) — The transposition rule `Des(Tᵗ) = {0, …, n − 2} \ Des(T)` is a target of two roadmaps

An implementer cannot tell which roadmap proves it, and two `Suggested.lean` files carry the same statement. In §1.1 (line 101) the README asks: "For a standard skew tableau T with n cells prove that `Des(Tᵗ)` is the complement of `Des(T)`", the Scope paragraph lists "the descents of transposes (§1.1)" among what this roadmap owns (line 565), and `Suggested.lean` states it as `skewDescents_transpose` (line 98). SymmetricFunctions §2.6, which this pull request adds and which §1.1 already lists in its needs, has the bullet "*Transposition.* `Des(Tᵗ) = {0, …, n − 2} \ Des(T)`" with the same Lean statement `skewDescents_transpose` in `TauCetiRoadmap/SymmetricFunctions/Suggested.lean` (line 261), on the same definition `skewDescents`.

The smallest change: in §1.1 replace the request to prove it by a citation ("by SymmetricFunctions §2.6"), drop "and the descents of transposes" from the owned list in Scope and add it to what SymmetricFunctions owns there, and remove `skewDescents_transpose` from this folder's `Suggested.lean` and from the *Suggested form* line of §1.1. The transposed count of pairs keeps using it through the existing needs line.

## R02 (P2) — The headline `s_μ p_α = Σ_λ χ^(λ/μ)(α) s_λ` is statable at the pins and is not stated

The Summary gives this expansion as what the skew characters are, and §2.2 item 1 proves it, but `Suggested.lean` states only the order independence, the case `μ = ∅` and the Littlewood–Richardson form. Its module docstring says "items 1, 2 and 4 of §2.2 need skew Schur functions in `Λ_R`" (lines 32–33). Item 1 contains no skew Schur function: its carriers are `s_μ`, `p_r`, `s_λ` and this file's own `skewCharacter`.

I wrote it against the pinned Tau Ceti and it elaborates with `sorry` as the only warning (one extra import, `TauCeti.RingTheory.MvPolynomial.Symmetric.Schur.MurnaghanNakayama`, where the one-strip case `TauCeti.psum_mul_schurPoly` lives):

```lean
theorem schurPoly_mul_prod_psum (R : Type*) [CommRing R] (σ : Type*) [Fintype σ] {n : ℕ}
    (μ : n.Partition) (a : List ℕ) (ha : ∀ x ∈ a, 0 < x) :
    TauCeti.schurPoly σ R μ * (a.map (MvPolynomial.psum σ R)).prod =
      ∑ lam : (n + a.sum).Partition,
        (skewCharacter (YoungDiagram.ofPartition μ) (YoungDiagram.ofPartition lam) a : R) •
          TauCeti.schurPoly σ R lam := by
  sorry
```

The positivity hypothesis is needed (`p_0` is the number of variables, while no rim hook is empty); the README has it ("a list of positive integers"). The smallest change: add this statement, or its stable form with `TauCeti.stableSchur` and `TauCeti.stablePsum`, and reword the docstring so that only items 2 and 4 are said to wait for skew Schur functions.

## C01 — Pak–Vallejo do not treat the patterns of §3.3

The source line of §3.3 (line 522) cites "Pak–Vallejo 2005, which relates these patterns to the other polyhedral models". Pak–Vallejo §5 defines Berenstein–Zelevinsky triangles as nonnegative labellings of a hexagonal graph with the relations (BZ1)–(BZ3), and their footnote on p. 2 warns that the triangles presented in Stanley's book are different, though strongly related (PakVallejo line 74, lines 313–327). The patterns of §3.3 are the book's form, with negative entries allowed and nonnegative partial sums. A reader who opens Pak–Vallejo for this definition will not find it. Say instead that Pak–Vallejo relate the hexagonal form of Berenstein–Zelevinsky triangles to Littlewood–Richardson triangles and hives.

## C02 — The Summary indexes the descent positions from 1, the layers from 0

The Summary says the count of tableaux with a descent at i "is the same for every `1 ≤ i ≤ n − 1`" (line 16), which is Stanley's indexing. With the Conventions (entries `0, …, n − 1`, descents in `{0, …, n − 2}`) the position `n − 1` never is a descent and `0` is left out; §1.2 item 1 states the range correctly as `i, j < n − 1`. Writing "for every i with `i + 1 < n`", or saying that the Summary numbers the entries from 1, removes the clash.

## C03 — The docstring of `descents` points at SymmetricFunctions §5.3

In `Suggested.lean` (line 66) the descent set of a straight tableau is attributed to "SymmetricFunctions §5.3". That section uses it; the definition, with the comparison to the skew notion, is the bullet "Straight shapes" of SymmetricFunctions §2.6, which the README's Conventions cite correctly. Change §5.3 to §2.6.

## N01 — Remarks about what was not checked stand in the text

The References paragraph says the first-edition pages "were not compared with the book" and the README carries four `UNVERIFIED` comments (lines 351, 686, 692, 729). A roadmap reads as timeless: either confirm the locators or cite the theorem numbers alone, without the remark.

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| §1.1 `Des(Q(σ)) = Des(σ)`, `Des(P(σ)) = Des(σ⁻¹)` | σ = 1 2 0 | P = 0 2 / 1, Q = 0 1 / 2; Des σ = {1} = Des Q; Des σ⁻¹ = {0} = Des P | holds | none |
| §1.1 pairs of descent sets | all (S, T), n = 0…5 | both sides equal as multisets over (S, T); n = 3, S = {0}, T = {1}: 1 = 1 | holds | none |
| §1.1 transposed form | n = 3, T = {1} | Des Q = Tᶜ iff Des Qᵗ = T; Lean needs `T ⊆ range (n − 1)`, present | holds | R01 (ownership) |
| §1.2 item 1 | all skew shapes, n ≤ 5 | count with descent at i constant in i (e.g. (2,1): 1, 1) | holds | none |
| §1.2 item 2 | same shapes | multiset of Des equals multiset of reflected sets | holds | none |
| §1.2 item 3 | (2,1)/(1) | `(1 − q)(1 − q²)/(1 − q)² = 1 + q` = Σ q^maj | holds | none |
| §1.2 item 4 | α = (1), (2), (1,1), (1,2); m = 2 | `[m]`, `[m+1,2]`, `q[m,2]`, `q²` on both sides | holds | none |
| §1.2 item 5 (`sum_pow_skewWeight_eq`) | all skew shapes, 1 ≤ n ≤ 4, m = 0…4 | tableau sum = Σ q^maj [m+n−1−des, n]; m = 0 gives 0 = 0 | holds | none |
| §1.3 `ι(r_α)` | α = (2,1) | σ ∈ {0 2 1, 2 0 1}; F_(2,1) + F_(1,2) | holds | none |
| §1.4 item 1 | n = 2, 3 | F₂ = 1 + qt; F₃ = 1 + qt + qt² + q²t + q²t² + q³t³; (2,1) gives (q+q²)(t+t²) | holds | none |
| §1.4 items 3–4 | log of the product | Σ_(i,j) Σ_n (qⁱtʲz)ⁿ/n = Σ zⁿ/(n(1−qⁿ)(1−tⁿ)) | holds | none |
| §1.5 Narayana count | n = 1…5 | 1; 1,1; 1,3,1; 1,6,6,1; 1,10,20,10,1 on both sides; k = 0 gives 0 | holds | none |
| §1.5 Check, maj on rect 2 3 | five tableaux | maj = 3, 5, 6, 7, 9; `q³[6]!/([3]![4]!)` expands to the same | holds | none |
| §2.1 reverse Kostka | (2), (1,1), (2,1) | 1 = 1; 0 = 0; 1 = 1; infinite-support content: both types empty | holds | none |
| §2.2 Checks | χ^(2,1)(3), χ^(2,2)(2,2), χ^(2,1)(2,1), (1,2) | −1; 2; +1 − 1 = 0; no tableau | holds | none |
| §2.2 item 1 | (1)·p₂; Lean probe | s₃ − s₁₁₁; statement elaborates at the pins | holds | R02 |
| §2.2 item 7 | δ = (2,1) | s = (p₁³ − p₃)/3 from χ = 2, 0, −1 | holds | none |
| §3.1 item 5 (`natCard_rectify_eq_natCard_lrTableau`) | all skew shapes, n ≤ 5, every target U | fibre size = c^λ_(μν) for each U; (3,2,1)/(2,1): 1, 2, 2, 1 | holds | none |
| §3.1 item 3, ℓ(ν) = 1 | column 0 / 1, ν = (2) | not a standardization; window i = 0 fails | holds | none |
| §3.2 items 2, 3, 4 | 3590 pairs of skew shapes, ≤ 5 cells | Σ_ν c c = pairs = SW bijections = NE bijections in every case | holds | none |
| §3.2 Checks | (2),(2); (2),(1,1); (1,1),(1,1) | 1 (identity; swap for NE); 0; 1 | holds | none |
| §3.3 `IsBZPattern`, count | r ≤ 3: 887 triples; r = 4: 150 triples | number of patterns = c^λ_(μν) in every case | holds | none |
| §3.3 explicit map | same triples | image of each LR tableau is a pattern; images distinct | holds | none |
| §3.3 Checks | r = 4, l = (1,2,0), m = (1,1,0), n = (1,2,1); r = 3, all (1,1) | exactly the two listed patterns; 2 | holds | C01 (source line) |
| Conventions, rim hooks and RSK | `IsRimHook`, `rsk`, `rsk_inv`, `rowWord_rsk_apply` opened | outer first; `(rsk n σ).2.2` is Q | agree | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.1 | WordAndPermutationStatistics §1.1 | yes | yes | `descentSet`, `majorIndex`, zero-indexed |
| §1.1 | SymmetricFunctions §2.6 | yes | yes | also states the transposition rule (R01) |
| §1.1 | TableauAlgorithms §1.3 | yes | yes | first row and column as longest subsequences |
| §1.2 | SymmetricFunctions §§2.2, 2.6, 3.2, 3.3, 5.1, 5.3 | yes | yes | monomial expansion, ρ, Gessel, `ps_q(F_α)` |
| §1.2 | SchurWeyl §7.1 | yes | yes | standardization, bounded skew tableaux |
| §1.3 | SymmetricFunctions §§1.5, 2.3, 5.1, 5.3, 5.4, 5.6 | yes | yes | `C_n`, `C′_n`, ribbons, ribbon coordinates |
| §1.3 | TableauAlgorithms §1.3 | yes | yes | for the refinement |
| §1.4 | SymmetricFunctions §§1.5, 3.3, 5.3 | yes | yes | `h ⊗ m` and power-sum forms; major-index formula |
| §1.4 | WordAndPermutationStatistics §1.1 | yes | yes | |
| §1.5 | SymbolicMethodAndCombinatorialClasses §§6.4–6.5 | yes | yes | bijection, peaks, `n · narayana n k` |
| §1.5 | SymmetricFunctions §2.6 | yes | yes | |
| §2.1 | SymmetricFunctions §2.2 | yes | yes | monomial expansion of `s_(λ/μ)` |
| §2.1 | PlanePartitions §2.1 | yes | yes | `ReverseSSYT`, complementation |
| §2.2 | TableauAlgorithms §2.2 | yes | yes | saturated chains |
| §2.2 | SymmetricFunctions §§1.2, 2.2 | yes | yes | multiplication rim-hook rule, power-sum basis over ℚ |
| §2.2 | SchurWeyl §§7.5, 7.10 | yes | yes | Hall form, `⟨p_μ, p_ν⟩` |
| §3.1 | TableauAlgorithms §§1.1, 1.2, 2.1, 2.3 | yes | yes | §2.3 gives independence of the target |
| §3.1 | SchurWeyl §§7.1, 7.2 | yes | yes | |
| §3.2 | TableauAlgorithms §1.1; SchurWeyl §§7.1, 7.5; SymmetricFunctions §2.2 | yes | yes | dual equivalence, orthonormality, half turn |
| §3.3 | SchurWeyl §7.2 | yes | yes | `c^κ_(μν) = c^κ_(νμ)` |

- Source locators checked against the text: 7 (Adin–Roichman Definition 10.4, Proposition 10.6, §10.3.3, Theorem 10.26 at AdinRoichman lines 2597, 2618, 2739, 2884; van Leeuwen Theorem 1.4.4, §1.5, Corollary 2.5.3 at vanLeeuwen lines 336, 410, 803); Pak–Vallejo §5 read (C01).
- Library declarations opened at the pin: 19 (`SkewSemistandardYoungTableau`, `content`, `readingWord`, `rowCount`, `ofRowCount`, `BoundedSkewSSYT`, `SkewStandardYoungTableau`, `transpose`, `rowWord`, `toRows`, `rsk`, `rsk_inv`, `rowWord_rsk_apply`, `robinsonSchensted`, `IsRimHook`, `rimHookHeight`, `LRTableau`, `gaussianBinomial`, `spechtCharValue_eq_sum_rimHook`). Both skew tableau structures carry `inner ≤ outer`, so the Lean statements without that hypothesis read 0 = 0 off containment.
- Cross-roadmap citations resolved: 20 rows above, all at this head.
- Dependency check: `depcheck: 52 roadmaps, 176 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning; the one-tactic probe (`first | rfl | simp` in place of each `sorry`) closed none of the 20 theorems; the statement of R02 elaborates.
- Pull request text: the row for this roadmap and the Sources paragraph agree with the head; nothing outside the roadmap folders and the record file changes.
- Downstream use: pairs of descent sets, 4 clauses: `Des` of a word → WordAndPermutationStatistics §1.1; `Des` of a tableau → SymmetricFunctions §2.6; RSK → Tau Ceti `TauCeti.rsk`; the count → §1.1, in Lean.
- Downstream use: `s_μ p_α = Σ χ^(λ/μ)(α) s_λ`, 4 clauses: `s_μ`, `p_r` → Tau Ceti `TauCeti.schurPoly`, `MvPolynomial.psum`; rim hooks → `YoungDiagram.IsRimHook`; `χ^(λ/μ)` → §2.2 `skewCharacter`; the identity → §2.2 item 1, absent from Lean (R02).
- Downstream use: `c^λ_(μν)` as a rectification count and as a pattern count, 4 clauses: `c` → `TauCeti.LRTableau`; rectification → SchurWeyl §7.1, read as insertion (TableauAlgorithms §2.1); patterns → §3.3 `IsBZPattern`; both counts in Lean.

Overlap check: read SchurWeyl, SymmetricFunctions, NonintersectingPathsAndLGV, TensorProductCombinatorics, TableauAlgorithms, PlanePartitions; the transposition rule for descents is shared with SymmetricFunctions §2.6, its owner (R01); hives and puzzles stay with TensorProductCombinatorics; nothing else shared.

Source independence: 8 passages compared with 3 sources (Adin–Roichman, van Leeuwen, Pak–Vallejo), none shared; largest share EC2, about 30 of 60 locators, text not readable; contents compared with EC2 by the section numbers cited (order here 7.23, 7.19, 7.23, 7.10, 7.17, A1.3): independent.

Research link: Layer 3 states the Littlewood–Richardson coefficient in the forms of Berenstein–Zelevinsky (1992) and Zelevinsky (1981), which Pak–Vallejo (2005) and van Leeuwen (2001) build on; Layer 1 is Gessel (1984) and Garsia–Gessel (1979), surveyed by Adin–Roichman (2015). Rests on the README's references and the three texts read.

Scope: mainstream mathematics — Stanley, EC2 (Cambridge University Press, 1999) and Berenstein–Zelevinsky (J. Algebraic Combin. 1, 1992) as listed in Pak–Vallejo's references; van Leeuwen (MSJ Memoirs 11, 2001) and Adin–Roichman (Handbook of Enumerative Combinatorics, CRC, 2015; arXiv text read). No cited manuscript or repository is the pull request author's.

## Not verifiable

- Stanley, EC2 (both editions): every locator, including the first-to-second edition correspondence the README flags; the title is behind the publisher's paywall and no legal copy was found.
- Macdonald I.3 Example 11, I.5, I.7, I.9 and Sagan §4.10 (flagged in the README), Fulton §§5.1–5.2, Aigner p. 361, Propp p. 564, Stanley's *Catalan Numbers* item 168 and A46: books not readable legally.
- Berenstein–Zelevinsky 1992, Zelevinsky 1981, Fomin–Greene 1993, Garsia–Gessel 1979, Deutsch 1999: publisher pages paywalled. Gessel 1984: the author's page could not be reached.
- The *Handbook* pages 951 and 954 and the page ranges flagged in the References: only the arXiv versions were read.

## Source issues

- none

## For the human reviewers

- Not tested: EC2 carries about half of the locators and its text could not be read; the README says its page numbers come from the Axiom blueprint, not from the book.
- Licence: the explicit bijection of §3.3 (the array `Ã`, the entry formula, the inverse by row counts) follows `YoungTableau/LittlewoodRichardson/BZPattern.lean` of AxiomMath/EnumerativeCombinatorics (Apache-2.0, copyright Colin Defant), which the README cites.
