# Review of TableauCombinatorics (pull request #6060 at abb8baf)

**Verdict:** needs changes

**Summary.** Changes are needed: one stated equivalence in §1.2 is false (two words can share a standardization without being relabellings of each other), six objects this roadmap states are also stated by other roadmaps (four in this same pull request, two in the open DifferentialPosets roadmap), and the symmetric-matrix theorem of the Summary is statable at the pins but absent from `Suggested.lean`, whose docstring says no matrix RSK exists. The counting theorems themselves (jeu de taquin form of the Littlewood–Richardson rule, both intertwining-number theorems, the Berenstein–Zelevinsky count, dual Greene, descents) were confirmed by exhaustive computation in small cases. There are seven small corrections and two format notes. Stanley's volume 2 could not be read, so none of its locators was checked; that is left to the human reviewers.

## R01 (P1) — Two words with the same standardization need not differ by a strictly monotone relabelling

§1.2 (line 180) asks for a proof that "two words have the same standardization iff they differ by a strictly monotone relabelling of their letter sets". The "only if" half is false, so the target cannot be proved as written. The words `0 0` and `0 1` both standardize to `0 1` (ties are numbered from left to right), and no map on letters sends `0 0` to `0 1`. The same happens for `1 0 1` and `1 0 2`, which is the pair in the section's own first Check.

The "if" half is true and is already the lemma on relabelling. The smallest repair is to replace the equivalence by the true criterion: `standardize u = standardize v` iff `u` and `v` have the same length and, for all positions `i < j`, `u_i ≤ u_j ⇔ v_i ≤ v_j`. The pair `0 0`, `0 1` would make a negative-control Check for the relabelling form.

## R02 (P2) — Four objects of this roadmap are stated a second time in other roadmaps of the same pull request

An implementer of either roadmap would build the object twice, and the Scope section claims ownership of one of them outright. In each case one roadmap should state the object and the other cite it.

- **Standardization of words.** §1.2 defines `standardize` and proves it is a permutation word, fixes permutation words and is invariant under strictly monotone relabelling; Scope (line 851) lists "standardization of words" as owned here. PermutationStatistics §1.1 (README lines 216–231) defines `standardize w : Equiv.Perm (Fin n)` with the same tie rule and proves the same three facts, and its Scope lists standardization of words as its own. PermutationStatistics is already a supplier of this roadmap. Repair: §1.2 cites PermutationStatistics §1.1 for the definition and those facts (the list form is `List.ofFn` of it), keeps the RSK and Knuth statements, and Scope drops the claim.
- **`ι(f) = Σ_α ⟨f, r_α⟩ F_α`.** §5.1 (line 697) proves Cor 7.23.6; SymmetricFunctions §5.6 (README lines 1304–1308) proves the same identity with the same locator. Repair: cite §5.6 and add it to the `*Needs:*` line.
- **Standard tableaux as linear extensions of the cells.** §2.2 (lines 313–316) constructs this equivalence; PPartitionsAndBinomialPosets §4.3 (README lines 664–666) proves that `T ↦ T⁻¹` is a bijection from `TauCeti.StandardYoungTableau λ` onto the linear extensions of `λ.cells`. Repair: one of the two cites the other; Scope currently names only promotion and evacuation as that roadmap's.
- **Reverse semistandard tableaux and complementation.** §5.4 defines reverse semistandard tableaux of a skew shape and the bijection `e ↦ N − 1 − e`; PlanePartitions §2.1 (README lines 194–200) defines `ReverseSSYT μ` and the same complementation for straight shapes. Repair: say in §5.4 that the straight case is PlanePartitions §2.1 and that this section owns the skew form, or move the definition to one place.

## R03 (P2) — The cover relation of Young's lattice and the chain count of `f^μ` are also stated by the open DifferentialPosets roadmap

§2.2 (line 309) proves that `μ ⋖ ν` iff `ν = μ.addCell c` for an addable cell `c`, and (line 320) that `f^μ` is the number of maximal chains of `[⊥, μ]`; `youngDiagram_covBy_iff` is in `Suggested.lean`. DifferentialPosets (pull request #3550, a new roadmap) proves the same cover description in its §4.2 (README lines 389–396) and `chainCount μ.card μ = TauCeti.standardCount μ` in its §4.3 (README lines 415–418), and its Scope claims "the 1-differential structure of Young's lattice with its chain counts". Neither README mentions the other, although this pull request's description says DifferentialPosets is cited by name.

Repair: cite DifferentialPosets §§4.2–4.3 for the cover description and the straight-shape chain count, and keep here what is new (the equivalence for skew shapes, the linear-extension and cone-path forms); or, if the author prefers to own the cover lemma, say so in Scope and agree the boundary with that roadmap, since two open roadmaps cannot both own it.

## R04 (P2) — The symmetric-matrix theorem is statable at the pins, and the docstring's reason for omitting it is wrong

The Summary lists as a result that symmetric matrices of natural numbers with row sums α correspond to single semistandard tableaux of content α (§4.1). The module docstring of `Suggested.lean` (line 41) says this is not statable: "no matrix RSK carrier". The pinned Tau Ceti has one: `TauCeti.robinsonSchenstedKnuth` and `TauCeti.robinsonSchenstedKnuthEquiv` in `TauCeti/Combinatorics/Young/KnuthCorrespondence.lean`, RSK for two-line arrays (lists of pairs sorted lexicographically, which are the finitely supported matrices). The following elaborates against that module with `sorry` as the only warning:

```lean
theorem probe_symm {α : Type*} [LinearOrder α] (ws : List (α × α))
    (h : (ws.map toLex).SortedLE) :
    (robinsonSchenstedKnuth ws).1 = (robinsonSchenstedKnuth ws).2 ↔
      (ws.map Prod.swap).Perm ws := by
  sorry

theorem probe_symm_bij {α : Type*} [LinearOrder α] :
    Set.BijOn (fun ws : List (α × α) => (robinsonSchenstedKnuth ws).1)
      {ws | (ws.map toLex).SortedLE ∧ (ws.map Prod.swap).Perm ws}
      {rows | rows.IsTableauRows} := by
  sorry
```

Repair: state the theorem on this carrier (with the content clause), import the module, list it under "From Tau Ceti", and correct the docstring. Dual RSK as a bijection still lacks dual insertion and can stay named as not statable.

## C01 — `knuthEquiv_one_two_one` repeats a README Check and closes with one term

`Relation.EqvGen.rel _ _ (KnuthMove.xzy [] [] le_rfl (by decide))` proves it, so it asks an implementer for nothing. The Check in §1.1 already records it; mark the declaration as a sanity check on the weak inequalities or leave it to the README.

## C02 — `knuthReadingWord_eq_reverse_readingWord` holds by unfolding the two definitions

After `simp [knuthReadingWord, SkewSemistandardYoungTableau.readingWord, List.reverse_flatMap]` the goal that remains is the row-wise identity `l = (l.reverse).reverse`. If it is meant as a check that the new definition agrees with Tau Ceti's, say so in its docstring (it has none).

## C03 — The `0`-`1` matrix count follows from three pinned lemmas and does not test dual RSK

§4.2 presents `M_(μν) = Σ_ξ K_(ξᵗμ) K_(ξν)` as the consequence of RSK*, and it is the only §4.2 statement in `Suggested.lean`. At the pin it follows by comparing monomial coefficients over ℤ in `TauCeti.stableEsymmPart_eq_sum_zeroOneMatrixCount_smul_stableMsymm`, `TauCeti.stableEsymmPart_eq_sum_kostkaNumber_conjugate_smul_stableSchur` and `TauCeti.stableSchur_eq_sum_kostkaNumber_smul_stableMsymm`, exactly as the library derives the `natMatrixCount` identity that the `*Needs:*` line already cites. Naming this route in §4.2 would tell the reader that the identity is cheap and that the bijection is the real target.

## C04 — Fomin's local rules for the RSK growth diagram are named but not stated

§4.3 (line 653) asks to prove that `G(i+1, k+1)` "is determined by" its three neighbours and whether `σ i = k`, "(rules L1–L4)". The four rules are not written, so the target does not say what to prove; §2.3 writes its local rule out in full. State the four cases (two distinct neighbours: their union; equal neighbours different from `G(i, k)`: add a cell one row lower; all three equal and `σ i ≠ k`: unchanged; all three equal and `σ i = k`: add a cell in the first row).

## C05 — The extra window condition in Lemma A1.3.6 only matters when ν has one row

§3.1 item 3 and the References say the lemma "needs the window condition for every row of ν including the last". The statement with all `i < ℓ(ν)` is correct, but for `ℓ(ν) ≥ 2` the condition at `i = ℓ(ν) − 1` follows from the one at `i = ℓ(ν) − 2` by restricting both sides to `[N_(ℓ−1), N_ℓ)` (§2.1: slides commute with restriction). So the corrected and uncorrected forms differ only for `ℓ(ν) = 1`, which is the case of the section's own Check (`ν = (2)`). One clause saying so would stop a reader looking for a larger discrepancy.

## C06 — The docstring's "every statement in the stable ring `Λ_R`" is broader than what the pins lack

It gives as the reason "no skew Schur function in `Λ_R` and no stable `QSym`". That covers §§5.1–5.2 and the skew statements of §5.5, but `TauCeti.stableSchur` and `TauCeti.stablePsumPart` exist at the pin, so `p_α = Σ_λ χ^λ(α) s_λ` (Cor 7.17.4) is not blocked by a missing carrier. Name the statements that are blocked and the carrier each lacks.

## C07 — The References present EC2 page numbers as those of the 1999 printing, while a hidden comment says they were not checked

The visible text (line 990) says "page numbers for EC2 refer to the 1999 printing"; an HTML comment two entries above says the Appendix 1 pages and the wording of (A1.126) come from a digest of the blueprint, not the book, and a second comment says the bibliographic details of the papers are from memory. A reader of the rendered page sees only the first. Either check the pages (pp. 345, 418, 421, 424, 428, 431 and the ranges 324–330, 362–364, 382–385, 413–437) against the book, or cite by theorem and equation number alone and say in visible text what was not checked.

## N01 — Docstrings

`knuthReadingWord_eq_reverse_readingWord`, `knuthCon_ofList_iff` and `knuthEquiv_standardize` have no docstring; the docstring of `KnuthMove` ends with a sentence about being replaced later, which is process wording.

## N02 — `*Needs:*` of §4.3

§4.3 uses `is(σ)` of §1.3 ("the number of layers is `is(σ)`") but lists only §2.2.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 reading word, Knuth classes | all words over `{0,1,2}`, length ≤ 5 (364) | `P(rows.reverse.flatten) = rows` in all; `1 2 1`, `2 1 1` both give `1 1 / 2`; `(4,4,3)/(2)`: `479356812` | holds | C01, C02 |
| 1.1 small-letter insertion | same 364 words, `k = 0..3` | `P(w.filter (<k))` = rows of `P(w)` filtered, empty rows dropped, in all | holds | none |
| 1.2 standardization | same words | recording words equal; destandardized `P(std w) = P(w)`; std constant on Knuth classes; `std(0 0) = std(0 1) = 0 1` | relabelling iff fails | R01, R02 |
| 1.3 dual Greene, shape criterion | same words, `k = 0..3` | `D_k` = first `k` column sums, `I_k` = first `k` row sums in all; `0 0`: `D_1 = 1`, `I_1 = 2` | holds | none |
| 1.3 Erdős–Szekeres, LIS counts | `n = 3`; `1 0 3 2`; `p = 0`, `w = []` | counts `1, 4, 1` = `1², 2², 1²`; `is = ds = 2` at length 4; empty word vacuous | holds | none |
| 2.1 (not sampled, touched by C05) | `(2,1)/(1)` both fillings; tie `· 1 / 1 2`; `T_w` for `1 0 2` | rectify to row `0 1`, column `0 / 1`; `1 1 / 2`; `0 2 / 1 = P(1 0 2)` | holds | none |
| 2.2 chains, linear extensions, cone paths | `μ = (2,1)`, `⊥`; `inner ≰ outer` | 2 chains = 2 tableaux = 2 paths; 1 = 1 = 1; both sides empty (structure carries `inner ≤ outer`) | holds | R02, R03 |
| 2.3 jdt growth diagram | `(2,1)/(2)`; `[ (1), (2,1) ]`, `[ (1), (3) ]`; `(2,1)/(1)` | trivial slide keeps sizes; two middles → `(1,1)`; chain → `(2)`; counts 1, 1 and `1·f^(1) = 1` | holds | none |
| 2.4 Δ and evacuation | `P = 0 2 / 1`; `w = 1 0 2`, `a = 1` | `Δ P = 0 1`; vacated cells labelled `2,1,0`; `evac = 0 1 / 2`, as in SchurWeyl §7.11; both sides row `1 2` | holds | none |
| 3.1 jdt form of LR (`natCard_rectify_eq_natCard_lrTableau`) | all `μ ≤ λ`, `|λ| ≤ 6`, `|λ/μ| ≤ 5`, every `U` (1137 triples) | #skew SYT with `P(word) = U` equals #LR tableaux in all; `(3,2,1)/(2,1)`: 2 per `U` of shape `(2,1)` | holds | C05 |
| 3.2 intertwining, bijections and pairs | 1500 random pairs of skew shapes, ≤ 4 cells, `|λ| ≤ 6` | `Σ c·c` = #SW-bijections = #NE-bijections = #inverse pairs in all; `(2),(2)`: 1; `(2),(1,1)`: 0 | holds | none |
| 3.3 BZ patterns | all `(λ, μ, ν)`, `r ≤ 3`, `|λ| ≤ 6`, entries in `[−4, 4]`; `r = 4` figure type | count = `c^λ_(μν)` whenever parts ≤ 4; `r = 4`: the README's two patterns; 971 LR tableaux map injectively to patterns | holds | none |
| 4.1 involutions | `n ≤ 6`, all permutations | #involutions `1, 1, 2, 4, 10, 26, 76` = `Σ f^λ`; fixed points = odd columns of `P` for each | holds | R04 |
| 4.2 dual RSK | `(0,0),(1,0)`; `M_((1,1),(1,1))`, `M_((2),(2))` | `P = 0 / 0`, `Q = 0 / 1`; `2 = 1·1 + 1·1`; `0 = 0` | holds | C03 |
| 4.3 inversion poset, growth | all `σ`, `n ≤ 6`; `σ = 2 0 1` | first row of `P` = last points' second coordinates, #layers = `λ_0`, in all; chains `∅,(1),(2),(2,1)`, `∅,(1),(1,1),(2,1)` | holds | C04, N02 |
| 5.1 descents of RSK tableaux | all `σ`, `n ≤ 6` | `Des Q = Des σ`, `Des P = Des σ⁻¹` in all; `1 2 0`: `{1}`, `{0}` | holds | R02 |
| 5.2 descents of skew tableaux | 155 skew shapes, `|λ| ≤ 6` | descent count constant in `i`; `Des`, reversed `Des` equidistributed; `m = 2`: `q`, `1+q+q²`, `q+q²` both sides | holds | none |
| 5.3 double Eulerian | `n = 2, 3` | `1 + qt`; six monomials, λ-sum `1 + (q+q²)(t+t²) + q³t³` | holds | none |
| 5.4 reverse tableaux | `(2)`, `(1,1)`, `(2,1)` content `(1,2)` | 1 and 1; 0 and 0; `0 1 / 1` and `1 1 / 0` | holds | R02 |
| 5.5 border-strip tableaux | `(2,1)` at `(3)`, `(2,1)`, `(1,2)`; `(2,2)` at `(2,2)`; `n = 0` | `−1`; `+1 − 1 = 0`; no tableau, `0`; `1 + 1 = 2`; one empty chain, `1` | holds | C06 |

- Downstream use: the jeu de taquin form of the Littlewood–Richardson rule (Summary, §3.1), 4 clauses: standard skew tableau → Tau Ceti `SkewStandardYoungTableau`; rectification → SchurWeyl §7.1, in Lean through §1.1's word and `robinsonSchensted`; standard tableau of shape ν → Tau Ceti `StandardYoungTableau`; `c^λ_(μν)` → Tau Ceti `LRTableau`.
- Downstream use: the dual Greene theorem (Summary, §1.3), 4 clauses: word over a linear order → `List α`; union of `k` strictly decreasing subsequences → §1.3 `maxUnionLength`; `P(w)` → Tau Ceti `robinsonSchensted`; column lengths → §1.3 `colLength`.
- Downstream use: descents of the RSK tableaux (Summary, §5.1), 4 clauses: permutation → `Equiv.Perm (Fin n)`; RSK → Tau Ceti `rsk` (`.2.1` insertion, `.2.2` recording, read off its definition); tableau descents → SymmetricFunctions §5.3 convention, inline in Lean; word descents → PermutationStatistics §1.1, inline in Lean.
- Source locators checked against the text: 1 (EC1 §3.5, pp. 295–298: linear extensions as maximal chains of `J(P)`, lattice paths, standard tableaux); every EC2 locator could not be read.
- Library declarations opened at the pin: 19 (`SkewSemistandardYoungTableau` with its `le` field, `readingWord`, `rowReadingWord`, `rowCount`, `ofRowCount` in `Combinatorics/Young/SkewTableau.lean`; `List.IsTableauRows` in `Schensted/Basic.lean`; `rowBump`; `robinsonSchensted`; `rsk`; `Equiv.Perm.rsk_inv`; `robinsonSchenstedKnuth`; `YoungDiagram.IsRimHook`, `rimHookHeight`; `IsAddable`, `addCell`; `initialDiagram`; `rowWord`, `toRows`, `rowSuperstandard`; `LRTableau.highestWeight` and its `Unique` instance; `spechtCharValue_eq_sum_rimHook`; the three lemmas of C03).
- Cross-roadmap citations resolved: 31, all found (table below).
- Dependency check output: `depcheck: 24 roadmaps, 101 edges, 0 problem(s)`; no UPWARD or CYCLE line; no change outside the folders the pull request owns.
- Elaboration: `Suggested.lean` elaborates at the pins, `sorry` the only warning; the 47 elaborated signatures agree with the README (three definitions drop an unused `[LinearOrder α]`); one-tactic probes: C01 closes, C02 reduces to `reverse (reverse l) = l`, `youngDiagram_covBy_iff` does not close by `simp`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SchurWeyl §7.1 | yes (main) | yes | Knuth relations with weak inequalities, insertion characterisation, conversions |
| 1.2 | SchurWeyl §7.1 | yes | yes | standardisation of skew tableaux; tie order is this README's reading |
| 1.2 | SchurWeyl §7.2 | yes | yes | matrix RSK, lexicographic biword |
| 1.3 | SchurWeyl §7.1 | yes | yes | Greene's theorem for weakly increasing subsequences |
| 2.1 | SchurWeyl §7.1 | yes | yes | slides with tie rules, inverse-slide law, rectification independence, Knuth iff equal rectification |
| 2.2 | SymmetricFunctions §5.2 | yes | yes | linear extension as a bijection |
| 2.3 | SchurWeyl §7.1 | yes | yes | slides, rectification |
| 2.4 | SchurWeyl §7.2 | yes | yes | evacuation, semistandard evacuation |
| 2.4 | SchurWeyl §7.11 | yes, only at the head of #5317 | yes | `RSK(σ^♯)`, `evac_n = evac`; the description names #5317 |
| 3.1 | SchurWeyl §7.1 | yes | yes | standardisation, rectification |
| 3.1 (text) | SymmetricFunctions §2.2 | yes | yes | `s_(λ/μ) = Σ c s_ν` with `LRTableau μ λ ν` |
| 3.1 (text) | SchurWeyl §7.10 | yes, only at the head of #5317 | yes | rule in `Λ_R` |
| 3.2 | SchurWeyl §7.1 | yes | yes | dual equivalence |
| 3.2 | SchurWeyl §7.5 | yes | yes | Hall form, Schur basis |
| 3.2 | SymmetricFunctions §2.2 | yes | yes | half-turn invariance |
| 3.3 | SchurWeyl §7.2 | yes | yes | `c^κ_(μ,ν) = c^κ_(ν,μ)` |
| 4.1 | SchurWeyl §7.2 | yes | yes | `RSK(Aᵀ) = (Q, P)` |
| 4.1 (text) | SymmetricFunctions §4.5 | yes | yes | Littlewood's identity |
| 4.2 | SchurWeyl §7.2 | yes | yes | biword order |
| 4.2 (text) | SymmetricFunctions §1.5 | yes | yes | `C′_n` |
| 5.1 | SymmetricFunctions §1.5 | yes | yes | `C_n`, `C′_n` |
| 5.1 | SymmetricFunctions §2.3 | yes | yes | ribbon Schur functions |
| 5.1 | SymmetricFunctions §§5.1, 5.3 | yes | yes | QSym, `ι`, `F_α`; Gessel's expansion |
| 5.1 | SymmetricFunctions §5.4 | yes | yes | `⟨r_α, r_β⟩` as a permutation count |
| 5.1, 5.3 | PermutationStatistics §1.1 | yes | yes | descent set, major index; also standardization (R02) |
| 5.2 | SymmetricFunctions §§2.2, 3.2, 3.3 | yes | yes | skew Schur, `ps_(n,q)`, `ps_q` |
| 5.2 | SymmetricFunctions §§5.1, 5.3 | yes | yes | `comaj` is defined in §5.3 |
| 5.2 | SchurWeyl §7.1 | yes | yes | standard skew tableaux |
| 5.3 | SymmetricFunctions §§1.5, 3.3, 5.3 | yes | yes | major-index formula in `ℤ[q]` |
| 5.4 | SymmetricFunctions §2.2 | yes | yes | monomial expansion of `s_(λ/μ)` |
| 5.5 | SymmetricFunctions §§1.2, 2.2; SchurWeyl §7.5 | yes | yes | power-sum basis over ℚ, multiplication rim-hook rule |

Overlap check: read SchurWeyl (main §§7.1, 7.2, 7.5; #5317 §§7.10, 7.11), SymmetricFunctions (this pull request's head, §§1.2–5.6 as cited), DifferentialPosets (#3550), PermutationStatistics, PPartitionsAndBinomialPosets, PlanePartitions; searched every open head and main for the plactic monoid, dual RSK, growth diagrams, border-strip tableaux, BZ patterns, dual Greene and the double Eulerian identity (TensorProductCombinatorics owns coplacticity and hives only; RiffleShufflesAndFiniteFieldPolynomials takes standardization from PermutationStatistics). Shared: standardization of words → PermutationStatistics §1.1; Cor 7.23.6 → SymmetricFunctions §5.6; tableaux as linear extensions → PPartitionsAndBinomialPosets §4.3 or here, to be chosen; reverse semistandard tableaux → PlanePartitions §2.1 (straight), here (skew); covers and chain counts of Young's lattice → DifferentialPosets §§4.2–4.3.

Source independence: 1 passage compared with 1 source (EC1 §3.5), none shared; largest share EC2 (every section's primary locators; Fulton 5 locators, EC1 one); EC2's text and contents could not be read, so wording and arrangement were not compared with it. By the README's own locators, Layers 1–3 draw on §A1.1, §A1.2, §A1.3 in that order, each mixed with material from §§7.10, 7.11, 7.23, an order the `*Needs:*` lines force (§2.1 needs §1.1; §3.1 needs §§2.1, 2.3); Layers 4–5 draw on §§7.13, 7.14, 7.23, 7.19, 7.10, 7.17, not in the book's order.

Research link: The targets are the combinatorial theorems of Knuth (1970), Greene (1974), Schützenberger, Lascoux–Schützenberger (1981), Haiman (1992), Fomin (1995) and Berenstein–Zelevinsky (1992) on RSK, the plactic monoid, jeu de taquin and Littlewood–Richardson coefficients, as the README's References list them; this rests on the README, not on a source read here.

## Not verifiable

- Every EC2 locator of the sampled sections (§§1.1–1.3, 2.2–2.4, 3.1–3.3, 4.3, 5.1–5.5), including the theorem numbers, the pages and the two claimed corrections to (A1.126) and Lemma A1.3.6: the book has no legal open copy (the publisher's page only), and the blueprint the README cites loads its content by script and returned no text.
- The pages 413–437 of Appendix 1 and the wording of (A1.126), which the README itself marks as unverified: same reason.
- The bibliographic details of the nine papers in the References, which the README marks as from memory: not checked, except that Knuth, Pacific J. Math. 34 (1970), 709–727 agrees with the reference in the pinned `KnuthCorrespondence.lean`.
- Fulton, *Young Tableaux*, §§2.1, 3.1, 4.1, 5.2, A.4.3: no legal copy.
- Whether `Suggested.lean` reuses declaration names of the Axiom repository: not compared.

## Source issues

- none

## For the human reviewers

- **Not tested.** EC2 carries nearly all the locators and could not be read; neither its wording nor its table of contents was compared with the README, and no EC2 theorem number or page was checked.
- **Licence.** The README says its sections were written from the Axiom Math formalization (Apache-2.0, commit 21382f1) and maps each section to its files in a Provenance table; whether `Suggested.lean` adapts that code was not compared.
- **Scope.** The README says the EC2 locators rest on a digest of that formalization's blueprint, not on the book (hidden comment in References, and the pull request description); a human with the book should decide whether that is acceptable for the two claimed corrections to it.
