# Review of TableauAlgorithms (pull request #6060 at 4610b53)
**Verdict:** accepted

**Summary.** Accepted: no finding. Every stated identity, Check and Lean statement that could be computed was recomputed on small cases (all posets with at most five elements, all words and permutations up to length six, all skew shapes with at most six cells) and none failed; `Suggested.lean` elaborates at the pins with `sorry` as its only warning. There are four small corrections (a page number, a consumer that does not cite this roadmap, and two statements that another roadmap also states) and three format notes, none blocking. Two things are left to the human reviewers: declaration names shared with Axiom's formalization, and that the source cited most (EC2) could not be read.

## C01 — Theorem 3.20.1 of EC1 is on p. 376 of the cited version, not p. 375

The Source line of §0.2 (line 162) gives "EC1 Theorem 3.20.1 (p. 375)", and the References say that EC1 pages are those of the author's version of 15 July 2011. In that version p. 375 ends with the sentence announcing the main result, and the theorem itself opens p. 376 (EC1 line 17700), the same page as Lemma 3.20.2, which §0.1 cites correctly. A reader who opens p. 375 finds the two figures and the definition of dual evacuation. Write "(p. 376)".

## C02 — PlanePartitions is named as a consumer, but it does not cite this roadmap

The Summary says the roadmap "feeds TableauEnumeration … and PlanePartitions" (line 48), and Downstream consumers says "PlanePartitions uses matrix RSK and the chains of §2.2" (lines 700–701). At this head `TauCetiRoadmap/PlanePartitions/README.md` never names TableauAlgorithms: it takes matrix RSK and `RSK(Aᵀ) = (Q(A), P(A))` from SchurWeyl §7.2 (its *Needs* lines 433 and 479) and from Tau Ceti's `TauCeti.robinsonSchenstedKnuthEquiv`, and it uses no chain of strips from §2.2. A reader planning the order of work is told of an edge that is not there. Either drop PlanePartitions from the two sentences, or, if PlanePartitions is meant to use §2.2 or §3.1, add the citation there.

## C03 — The equivalence `rect S = rect T ↔ KnuthEquiv` of §2.1 is also a stated result of SchurWeyl §7.1

§2.1 asks to prove `JdtEquiv S T ↔ rect S = rect T ↔ KnuthEquiv (knuthReadingWord S) (knuthReadingWord T)` (line 377). The second bullet of SchurWeyl §7.1 on main already states "two skew tableaux are Knuth equivalent iff their rectifications agree", while the Scope of this roadmap lists what it leaves to SchurWeyl §7.1 without that statement, so the second equivalence has two owners. What is new here is `JdtEquiv`, the single-slide lemma, and the choice of word: SchurWeyl defines only the top-down, right-to-left word, and with that word the statement fails for repeated letters (`1 2 1 ≡ 2 1 1`, but their reversals `1 2 1` and `1 1 2` insert to `1 1 / 2` and `1 1 2`). One clause repairs it: say that the second equivalence is SchurWeyl §7.1's, read with the Knuth reading word of §1.1, and that §2.1 adds the first.

## C04 — The count of saturated chains from `⊥` to `μ` in §2.2 is also stated by DifferentialPosets §4.3

§2.2 ends by deducing that "the saturated chains from `⊥` to `μ` and the cone paths to `μ` both number `f^μ`" (lines 430–431). The open roadmap DifferentialPosets states the same count in its §4.3 (`chainCount μ.card μ = TauCeti.standardCount μ`, by the corner recursion). The Scope gives DifferentialPosets "the enumeration of chains and walks in differential posets by the commutation relation", and §3.1 already says of `Σ f^λ` that DifferentialPosets obtains it another way; §2.2 says nothing. The bijection for skew shapes is this roadmap's own and is not in question. Add the matching sentence to §2.2: the count for `μ = ⊥` is also DifferentialPosets §4.3's, and the equivalence here refines it.

## N01 — `Suggested.lean` imports two other roadmaps' modules

Lines 8–9 import `TauCetiRoadmap.LabelledPosetsAndRankSelection.Suggested` and `TauCetiRoadmap.WordAndPermutationStatistics.Suggested`, for `LinExt` and `standardize`. The file is meant to import Mathlib and Tau Ceti modules only, so that it elaborates without another roadmap's file. Both definitions are one line (a subtype of `Fin (Fintype.card P) ≃ P`; `(Tuple.sort w)⁻¹`); they would be written out here as `KnuthMove` is, with the sentence saying whose objects they are.

## N02 — Two declarations have no docstring, and seven Lean names are not in the README

`existsUnique_isPromotionChain` and `isTableauRows_colInsert` carry no docstring. `tauFun`, `tauFun_mem`, `existsUnique_isPromotionChain`, `knuthReadingWord_eq_reverse_readingWord`, `KnuthMove`, `knuthCon_ofList_iff` and `wordShape` are declared but appear in no "Suggested form" line.

## N03 — The References carry working notes

Four hidden comments say "UNVERIFIED" (Sagan, Fulton, Aigner, the printed Adin–Roichman chapter), and the EC2 entry ends "Theorem numbers were taken from the Axiom blueprint; their wording was not compared with the printed book." These describe how the text was written; once the locators are checked they would go, and until then a plain version note ("cited by the numbering of …") reads better than a status.

## Questions for the author

- §3.1 cites "EC2 §7.13, Theorem 7.13.5" for symmetric matrices. Axiom's label for Theorem 7.13.5 (p. 328) is the theorem that the growth diagram of `w` yields `(P_w, Q_w)`, which is the subject of §3.3, whose Source line does not cite it. Should it move to §3.3? EC2 has no legal copy I could read, so this rests on Axiom's label alone.
- Knuth 1970 is cited as "§5" both for symmetric matrices (§3.1) and for dual RSK (§3.2). Is it the same section for both? The paper could not be fetched.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 `τ_i` involutive, commuting; orders in the Check | 3-antichain; `{a<c, b}`; all 408 posets with ≤ 5 elements | `τ_0` then `τ_1` has order 3 on both; `τ_i² = id`, commutation hold everywhere | true | none |
| 0.1 word identities (`words_relations`) | universal group on `τ_0..τ_(j−1)`, `j = 0..8`, by normal forms | `γ_j² = 1`, `γ*_j² = 1`, `δ_j^(j+1) = γ_j γ*_j`, `δ_j γ_j δ_j = γ_j` all hold; `γ_2 ≠ γ*_2`, `δ_2³ ≠ 1` | true | none |
| 0.2 promotion by sliding = word `δ_(p−1)` | N poset `abdc`; all posets ≤ 5 elements | sliding gives `bdac`; word gives `bdac`; equal on every linear extension | true | none |
| 0.2 evacuation by freezing = `γ`, dual = `γ*` | all posets ≤ 5 elements | freezing and word agree; reversed-dual and `γ*` agree | true | none |
| 0.2 Schützenberger (`promotion_evacuation`) | N poset; antichain; `{a<c,b}`; all posets ≤ 5 | `∂⁴(abdc) = bdac = ε*(ε(abdc))`; `ε(ε*(abdc)) = bacd`; `∂ε∂ = ε` everywhere | true; order of factors as stated | none |
| 1.1 Knuth classes = fibres of `P` | all words: 3 letters length ≤ 6, 4 letters ≤ 5, 2 letters ≤ 8 | 259, 441, 95 classes on each side; `w ≡ reading P(w)`; `P(reading T) = T` | true | none |
| 1.1 small-letter lemma, deletion of letters | same words, every cut `k` | `P(w|<k)` equals `P(w)` cut below `k`; classes preserved under both deletions | true | none |
| 1.1 Checks | `(4,4,3)/(2)` tableau; `1 2 1`, `2 1 1`; `1 0 1`, `1 1 0` | word `4 7 9 3 5 6 8 1 2`; both insert to `1 1 / 2`; both to `0 1 / 1` | true | none |
| 1.2 standardization criterion | all pairs of words on 3 letters, length ≤ 5 | equal standardization ⇔ same comparisons at `i < j`: 0 mismatches | true | none |
| 1.2 recording word, destandardization, Knuth | same words as 1.1 | recording words equal; relabelled `P(stdWord w) = P(w)`; classes map into classes | true | none |
| 1.3 dual Greene, Greene, first row | words on 3 letters ≤ 6, 4 letters ≤ 5, `k = 0..3` | `D_k` = first `k` column sums; `I_k` = first `k` row sums; least final letters = first row | true | none |
| 1.3 counts by `is`, `ds` | all permutations, `n ≤ 6` | `n = 3`: `1, 4, 1`; joint counts equal `Σ (f^λ)²` over `λ_0 = p`, `q` rows | true | none |
| 1.4 column insertion | all words above, all letters | `P(x w) = x → P(w)`; row and column insertion commute; `1 → (1 2) = 1 1 2` | true | none |
| 2.1 slides, restriction, descents | 1684 slides of skew semistandard tableaux, ≤ 6 cells, 3 letters | `P` of the Knuth word unchanged; restrictions rectify alike; `rect T = P(word)`; descent sets kept | true | none |
| 2.2 chains, strips, cone paths | `(2,1)`; `d = 2`; `μ = λ`; `¬ μ ≤ λ` | 2 chains, 2 paths; `0 0 / 1`, `0 1 / 1`; one empty chain; both sides empty | true | none |
| 2.3 growth rectangle, symmetry, counts | 524 pairs `(T, R)`, shapes ≤ 6 cells | middle diagrams = `{G(k,j), G(k+1,j+1)}`; `rect S = R`; map injective; count identity holds for every `U` | true | none |
| 2.4 triangle, local rule, reflection | all permutation words `n ≤ 6`; all standard tableaux ≤ 7 cells | local rule holds; `G_(evac P)(k,j) = G_P(N−j, N−k)`; `evac(0 2 / 1) = 0 1 / 2` | true; `k < j` needed (`k = j` fails) and is assumed | none |
| 2.5 tableau promotion and evacuation | all standard tableaux ≤ 7 cells | poset `∂`, `ε` equal sliding `∂`, `evac`; `G_(∂P)(k,j) = G_P(k+1,j+1)` | true | none |
| 3.1 symmetric matrices, trace, involutions | all `3 × 3` matrices, entries ≤ 2, sum ≤ 5; permutations `n ≤ 6` | `P = Q` ⇔ symmetric; trace = odd columns; `4 = 1+2+1`, `10 = 1+3+2+3+1` | true | none |
| 3.2 dual RSK | 64 matrices `2 × 3`; `[[2]]`; all lists of 4 pairs | 64 distinct images, 64 target pairs; `P = (P(reversed word))ᵗ`; `[[2]]` gives `Q = 0 / 0` | true | none |
| 3.3 layers and Fomin's rules | `σ = 2 0 1`; `1 0`; all permutations `n ≤ 6` | first rows `0 1`, `0 2`; rule 2 gives `(1,1)`; rules 1–4 and `G_(σ⁻¹)(i,k) = G_σ(k,i)` hold | true | none |
| C03: reading word in §2.1 | `1 2 1`, `2 1 1` and their reversals | equivalent, `P = 1 1 / 2`; reversals insert to `1 1 / 2` and `1 1 2` | the Knuth word is needed | C03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | LabelledPosetsAndRankSelection §1.1 | yes (this pull request) | yes: defines `LinExt P` | |
| 0.2 | LabelledPosetsAndRankSelection §1.1 | yes | yes | |
| 1.1 | SchurWeyl §7.1 | yes (main) | yes: Knuth relations, characterization by insertion tableaux, row-list conversions | |
| 1.2 | WordAndPermutationStatistics §1.1 | yes (this pull request) | yes: `standardize`, invariance under strictly monotone maps | |
| 1.2 | SchurWeyl §§7.1–7.2 | yes | yes: standardization of skew tableaux; matrix RSK | |
| 1.3 | SchurWeyl §7.1 | yes | yes: Greene's theorem for weakly increasing unions | |
| 1.4 | SchurWeyl §7.1 | yes | yes: Knuth relations and insertion | |
| 2.1 | SchurWeyl §7.1 | yes | yes: slides with the tie rule, rectification, independence | see C03 |
| 2.1 | SymmetricFunctions §2.6 | yes (this pull request) | yes: descents of standard skew tableaux | |
| 2.2 | LabelledPosetsAndRankSelection §1.1 | yes | yes | |
| 2.2 | PartitionProductsAndShapes §4.1 | yes (this pull request) | yes: `μ ⋖ ν` iff `ν = μ.addCell c` | |
| 2.3 | SchurWeyl §7.1 | yes | yes: slides | |
| 2.4 | SchurWeyl §§7.1–7.2 | yes | yes: rectification; evacuation of standard tableaux | |
| 2.5 | SchurWeyl §7.2 | yes | yes: evacuation | |
| 3.1 | SchurWeyl §7.2 | yes | yes: `RSK(Aᵀ) = (Q(A), P(A))` | |

- Source locators checked against the text: 11 (Stanley, *Promotion and evacuation*, arXiv v2: Theorem 2.1 pp. 4–5, Lemma 2.2 p. 6, proof pp. 7–8, the note on tableaux p. 3, the citation of Haiman's Lemma 2.7 p. 5; EC1: Theorem 3.20.1, Lemma 3.20.2; Adin–Roichman arXiv v2: Definition 2.3, §2.5, Prop. 4.3, Definition 4.7, Cor. 4.12, Theorem 4.13); one wrong (C01).
- EC2 numbers compared second-hand with Axiom's labels at commit 21382f1: 7.10.3, 7.11.6, 7.13.3–7.13.7, 7.13.9, 7.14.2, 7.23.13, 7.23.17, A1.1.4, A1.1.6, A1.1.8, A1.1.10, A1.2.3, A1.2.4, A1.2.7, A1.2.9 all exist there with the subjects the README gives them, except the question on 7.13.5.
- Library declarations opened at the pin: `TauCeti.rowBump` (`Combinatorics/Young/RowInsertion.lean`), `TauCeti.rowInsert`, `TauCeti.appendToRow`, `List.IsTableauRows` (`Schensted/Basic.lean`), `TauCeti.robinsonSchensted`, `TauCeti.rsk`, `Equiv.Perm.rsk_inv`, `TauCeti.robinsonSchenstedKnuth`, `TauCeti.robinsonSchenstedKnuthEquiv`, `TauCeti.SkewSemistandardYoungTableau` and its `readingWord`, `TauCeti.SkewStandardYoungTableau` (carries `inner ≤ outer`), `YoungDiagram.InterlacedBy`, `TauCeti.StandardYoungTableau.initialDiagram`, `toRows`, the three stable expansions of §3.2. The pin has no slides, rectification, Knuth equivalence, plactic monoid or evacuation.
- Cross-roadmap citations resolved: 15 (table above); every `*Needs:*` line read.
- Dependency check: `depcheck: 52 roadmaps, 176 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 04537b094da9`.
- Elaboration: `Suggested.lean` elaborates, 41 `sorry` warnings and nothing else. `#check` of 21 declarations compared with the README: binders as stated; in `rskGrowth_localRules` the indices are `↑i + 1` in `ℕ`, no wrap-around. One-tactic probe (`rfl`, `simp`) on nine sorried statements: none closes.
- Downstream use: Schützenberger's theorem, 5 clauses: finite poset → Mathlib; `LinExt P` → LabelledPosetsAndRankSelection §1.1; `τ_i` → §0.1; `∂`, `ε`, `ε*` → §0.2; the identities → §0.2 (`promotion_evacuation`).
- Downstream use: one tableau per Knuth class and the plactic bijection, 5 clauses: words over a linear order → Mathlib; Knuth relations → SchurWeyl §7.1; `P(w)` → `TauCeti.robinsonSchensted`; tableau → `List.IsTableauRows`; reading word, monoid → §1.1.
- Downstream use: the count behind TableauEnumeration's jeu de taquin rule, 5 clauses: shapes → Mathlib `YoungDiagram`; standard skew tableaux → `TauCeti.SkewStandardYoungTableau`; rectification → SchurWeyl §7.1, in Lean as insertion of the Knuth word by §2.1; `U` → `TauCeti.StandardYoungTableau`; `f^μ` → `TauCeti.standardCount`.

Overlap check: read SchurWeyl (main, and its two open revisions, which keep §§7.1, 7.2, 7.11), SymmetricFunctions, NonintersectingPathsAndLGV, DifferentialPosets (open); shared: `rect ⇔ Knuth` with SchurWeyl §7.1, owner SchurWeyl (C03); chains from `⊥` counted by `f^μ` with DifferentialPosets §4.3 (C04). A search of every open head and of main for the plactic monoid, promotion and evacuation, growth diagrams, dual RSK and column insertion found no other owner. Ownership against board packages was not checked.

Source independence: 15 passages compared with 3 sources (Stanley's article, EC1, Adin–Roichman), none shared; largest share EC2 with Fomin's appendix, 13 of 48 source citations, text not readable; contents compared with EC2 through the section and page numbers in Axiom's labels: the layers run EC1 §3.20; A1.1, 7.11, 7.23; A1.2, 7.10; 7.13, 7.14, which is not the book's order: independent.

Research link: Layer 0 is Schützenberger's promotion and evacuation (1972) in the form of Haiman (1992) and Stanley (2009); Layer 1 is Schensted (1961), Knuth (1970), Greene (1974) and Lascoux–Schützenberger (1981); Layers 2–3 are Fomin's growth diagrams (1994, 1995). From the README's source lines and Stanley 2009, §2.

Scope: mainstream mathematics — Stanley, Electron. J. Combin. 16(2) (2009); Stanley, EC1, Cambridge University Press 2012; Knuth, Pacific J. Math. 34 (1970); Schensted, Canad. J. Math. 13 (1961); Fomin, J. Algebraic Combin. 4 (1995). Venues from the texts read and from the DOI landing pages; no cited author is the pull request's author.

## Not verifiable

- EC2 (every locator, including Fomin's appendix): no legal copy; only the second-hand comparison with Axiom's labels above.
- Sagan, Fulton, Aigner (the three locators the README flags as unverified): no legal copy.
- Adin–Roichman, pages 903–904 and 908–912 of the printed Handbook chapter (flagged as unverified): only the arXiv version was readable; its numbering is the one the README uses.
- Knuth 1970 and Schensted 1961: the publishers' pages are open but on hosts the sources service does not accept.
- Haiman 1992, Fomin 1994 and 1995, Greene 1974, Schützenberger 1972, Lascoux–Schützenberger 1981: paywalled or not found. Haiman's Lemma 2.7 is confirmed second-hand by Stanley's article, p. 5.

## Source issues

- none

## For the human reviewers

- Licence: `Suggested.lean` shares the names `deltaWord`, `gammaWord`, `gammaStarWord`, `KnuthMove`, `KnuthEquiv`, `stdWord`, `colInsert` with AxiomMath/EnumerativeCombinatorics (Apache-2.0, commit 21382f1, `Poset/Promotion/PromotionEvacuation.lean`, `YoungTableau/Knuth/KnuthEquivalence.lean`); the definitions differ, and the README cites the repository.
- Not tested: EC2 carries the largest share of the locators (13 of 48) and could not be read; wording and arrangement were not compared with its text.
