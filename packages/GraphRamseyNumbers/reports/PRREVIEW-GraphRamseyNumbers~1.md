# Review of GraphRamseyNumbers (pull request #10880 at 0843323)
**Verdict:** needs changes

**Summary.** Changes are needed: three sentences assert false mathematics, though every numbered theorem and every Lean statement survived the degenerate-case pass. The proof route of 7.1 fixes a vertex where the source maximises over all vertices (a star colouring refutes it), the Summary states Burr's bound without `|H| ≥ s(G)`, and the Conventions' "`0` exactly when some target has no vertices" fails for infinite targets or infinitely many colours. There are five small corrections and no format notes. The survey DS1, both Cockayne–Lorimer papers and Chvátal's note could not be read, so their locators are unverified; a human decides on the use of the author's own Lean Pool libraries.

## R01 (P2) — The route of 7.1 fixes the vertex `p`, and for a fixed vertex the maximal pair of paths need not cover every vertex.

An implementer who follows the sketch tries to prove a false lemma. In 7.1 (line 396) the route reads "fix a vertex `p`; among pairs of a path of colour `0` and a path of colour `1` that share only `p`, one of maximal total length covers every vertex". Take `N ≥ 4` vertices, every edge at `p` of colour `0`, every other edge of colour `1`. A path of colour `0` through `p` has at most three vertices, and a path of colour `1` through `p` is `p` alone, so every pair at `p` covers at most three vertices. The source's footnote (Gerencsér and Gyárfás, printed p. 169; GerencserGyarfas line 114–117) takes the maximum over all vertices `P` and all pairs; in the example the pair at a leaf `a` (colour `1`: `b, a, c, …`; colour `0`: `a, p`) covers everything.

The smallest change: "among all vertices `p` and all pairs of a path of colour `0` and a path of colour `1` that share only `p`, one of maximal total length covers every vertex". The theorem `graphRamseyNumber₂_pathGraph_le` is unaffected.

## R02 (P2) — The Summary states Burr's bound for every connected `H`, and it is false without `|H| ≥ s(G)`.

The Summary (lines 13–14) says "`R(G, H) ≥ (χ(G) − 1)(|H| − 1) + s(G)` for connected `H`". For `G = K_{3,3}` and `H = K₁`: `χ(G) = 2`, `s(G) = 3` (the proper 2-colouring is unique, with classes 3 and 3), so the right side is `1 · 0 + 3 = 3`, while `R(K_{3,3}, K₁) = 1`. Section 1.2 and the Lean statement both carry the hypothesis `s(G) ≤ |H|`; the Summary drops it.

The smallest change: "for connected `H` with `|H| ≥ s(G)`" in the Summary.

## R03 (P2) — The number is not "`0` exactly when some target has no vertices": it is also `0` whenever no `n` has the property.

The Conventions (lines 46–47) say the infimum "is `0` exactly when some target has no vertices", for a family with no finiteness assumed, and 0.1 stresses that the definition is for every family and every type of colours. An implementer reading this as the junk-value rule gets it wrong in two ways. With one colour and the target `⊤` on `ℕ`, no finite graph contains the target, the set of `n` is empty and the infimum is `0`, yet the target has vertices. With colours `ℕ` and targets `K_{k+3}`, colouring every edge of `Kₙ` with colour `n` defeats every `n` (colour `n` holds `Kₙ`, which has no `K_{n+3}`; every other colour is edgeless), so the number is again `0`.

The smallest change: "for finitely many colours and finite targets it is `0` exactly when some target has no vertices; when no `n` has the property (possible for infinite targets or infinitely many colours) it is `0` as well".

## C01 — The footnote cited in 7.1 is on printed page 169, not 168.

7.1 (line 396) cites "footnote on p. 168". In the paper the footnote mark follows the extremal examples on p. 169 and the footnote text stands at the foot of that page (GerencserGyarfas lines 98 and 114). Page 168 holds Theorem 1 and conditions (i)–(iii), which 7.2 cites correctly.

## C02 — The sketch of 7.2 takes the longest path in the colour of the shorter target; the paper takes it in the colour of the longer one.

7.2 (lines 404–406) says "following the paper: induction on the longer path; take a longest path of colour `0`… build a path of colour `1`". With `m ≤ n`, colour `0` asks for the shorter path `Pₘ`. In the paper the induction on `k` yields a path of length `k − 1` in the graph that should contain the longer path, and conditions (i)–(iii) then build the shorter path in the complement (GerencserGyarfas lines 50–66). Exchange the two colours in the sketch, or say "take a longest path of colour `1`… build a path of colour `0`".

## C03 — The equality case of 5.2 fails at `n = 0`.

5.2 (lines 323–324) says the bound "is an equality exactly when `n` is odd and every degree is `(n − 1)/2`". For `n = 0` both sides are `0 · (−1) · (−5) = 0` and `24 · 0 = 0`, an equality with `n` even. Add "for `n ≥ 1`".

## C04 — Two `*Needs:*` lines do not match the routes: 0.2 and 0.4 lean on each other, and 2.2 uses 0.5.

0.2 lists 0.4, but what its route uses is monotonicity of the property (`GraphRamseyProp H' n` implies `GraphRamseyProp H n` when `H k ⊑ H' k`), which needs no finiteness and is not a stated item. The theorem 0.4 states, `R(H) ≤ R(H')`, needs the set for `H'` to be nonempty, which is the existence half of 0.2; without it the infimum for `H'` is `0` and the inequality fails. Stating the property-level monotonicity in 0.1 or at the head of 0.2, and listing 0.2 among the needs of 0.4, removes the hidden loop. In 2.2 the lower bound is 1.1 applied to `(Kₘ, T)` and then symmetry, and the upper bound is argued in the red/blue form, so its line should list 0.5.

## C05 — The two theorems of 0.6 in `Suggested.lean` are boundary values, and the file calls all 36 statements headline theorems.

`graphRamseyNumber₂_top_two` and `graphRamseyNumber₂_bot_left` compute degenerate values, which the README already records in 0.6 with its Checks; as acceptance tests they ask little of an implementer. If they are kept as sanity checks on the definition, say so in their docstrings, or leave them to the README. The module docstring (lines 7–9) says the file states "the roadmap's headline theorems", while it also states the containment characterisations 3.0, 4.0, 6.0, 7.0 and the constructions 3.1, 3.2; "headline theorems and the interface lemmas they are stated through" would describe it.

## Questions for the author

- DS1 is cited as "revision 18 (24 April 2026)" with locators §1, §4.1.1(a)–(d), §5.1(a), §5.3(b),(g), §5.5, §5.15, §5.18(a), §6.6(e). The survey's host is not one the sources service reads, so none of these was checked. Are they the numbers of revision 18 as published, and does §5.15 state Burr's bound with the hypothesis `|H| ≥ s(G)`?
- 8.2 and 8.3 give the lower-bound colourings but name no route or source for the upper bounds beyond the layer's opening attribution. Is the proof of Károlyi and Rosta, named in 8.1, the intended route for all three rows?

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 definition, junk values | `K` empty; a target on an empty type; one colour, target `⊤` on `ℕ`; colours `ℕ`, targets `K_{k+3}` | empty `K`: property iff `n ≥ 2`, number 2; empty target: 0; infinite target: set empty, 0; `ℕ` colours: set empty, 0 | Conventions sentence false | R03 |
| 0.1 Check, one colour | `H` finite, `K = Unit` | colour graph is `⊤` on `Fin n`; `H ⊑ ⊤` iff `|H| ≤ n` (`isContained_top_iff`); number `|H|` | true | none |
| 0.2 existence (sampled) | `K` empty; an empty target; `K₂, K₂` | empty `K`: holds iff `2 ≤ n`; empty target: holds for all `n`, number 0; `K₂,K₂`: fails at 1, holds at 2 | true; transfer to `U` needs no finiteness | C04 |
| 0.3 complete targets (sampled) | any `K`; `f k = 0, 1, 2` | `RamseyProp` asks an `f k`-clique in `C.labelGraph k`; same as `K_{f k} ⊑` by `not_cliqueFree_iff_top_isContained`; sets equal, infima equal | true for every `K` | none |
| 0.4 monotonicity (sampled) | `K = ℕ`, `H' k = K_{k+3}`, `H k = K₂` | without `Finite K`: `R(H') = 0`, `R(H) = 2`, inequality fails; with it the `H'` set is nonempty | hypotheses needed and present | C04 |
| 0.5 red/blue form | `toTopEdgeLabeling`: edges 1, non-edges 0 | colour 0 = `G'ᶜ`, colour 1 = `G'`; complementing `G'` gives `G ⊑ G' ∨ H ⊑ G'ᶜ` | true | none |
| 0.6 | `G` empty; `G = K₁`; `K̄₀`; `K₂,K₂`; `K₃,K₂`; `K̄₃,K₂` | 0 = 0; 1 = 1; 0 = 0; 2; 3; 3 | true | C05 |
| 1.1 Chvátal–Harary (sampled, headline) | `(K₁,H)`; `(K₂,K₂)`; `(K₃,2K₂)`; `(K₂, K₂ ∪ 5K₁)`; empty `G` | bound 1 ≤ R; 2 ≤ 2; 3 ≤ 5; 2 ≤ 7; empty `G`: R = 0 < 1, excluded by `Nonempty` | true | none |
| 1.2 Burr (headline) | `(K_{3,3}, K₁)`; `(K₂,K₁)`; `(Kₘ, T)` | without `s ≤ |H|`: 3 > 1; `(K₂,K₁)`: 1 ≤ 1; trees: `(m−1)(n−1)+1`, equality by 2.2 | section and Lean true; Summary false | R02 |
| 2.1 greedy embedding | `n = 1`; leaf step | `0 ≤ δ`, `K₁ ⊑ G` as `U` nonempty; parent has ≥ `n−1` neighbours, ≤ `n−2` used | true | none |
| 2.2 Chvátal (sampled, headline) | `m = 0, 1, 2`; `P₃,K₃` | `m=0`: R = 0 ≠ 1, excluded; `m=1`: 1 = 1; `m=2`: `n` = `n` (0.6); 5 = 5; neighbour count `(n−1)(m−2)+1` | true | C04 |
| 3.0 stars (sampled) | `a = 0`; infinite degree | `K_{1,0} ⊑ G` iff `V` nonempty; right side `∃ v, 0 ≤ encard` iff nonempty | true | none |
| 3.1, 3.2 regular graphs and colourings | `N = 0, 1, 2`; `(N,d) = (3,1)`; `K` empty | `N=0` vacuous; `(3,1)` excluded by parity; `K` empty forces `N ≤ 1`, colouring exists; `⌊d/2⌋ < N/2` so `±j` distinct | true | none |
| 3.3, 3.4 stars (headline) | `(1,1)`, `(2,2)`, `(1,2)`, `(2,4)`; one colour; three `K_{1,2}`; `K` empty | 2, 3, 3, 5; one colour `a+1` both parities; `Z=3`: 5; empty: 2; two-colour case of 3.4 equals 3.3 | true | none |
| 4.0 disjoint cliques (sampled) | `m = 0, 1`; `n = 0` | `m=0`: both sides true (empty sets pairwise disjoint); `m=1`: `n` distinct vertices; `n=0`: `M = ⊥` | true | none |
| 4.1 matchings (sampled, headline) | one colour; `(2,2)`; `m ≥ n` | `2n`; 5; `2m+n−1`; colouring has `n_{k₀} + ∑(nₖ−1)` vertices = R − 1, matchings bounded as claimed | true; locator not read | none |
| 4.2 triangles (sampled, headline) | `m = n ≥ 2`; `(1,1)` | `5n`; `(1,1)` excluded, `R(K₃,K₃) = 6 ≠ 5` | consistent; source not read | none |
| 5.1 identity (sampled) | count of mixed triangles | each mixed triangle has 2 mixed vertices; `2·mono + 2·mixed = 2·C(n,3)` | true | none |
| 5.2 Goodman (sampled, headline) | `n = 0, 1, 5, 6` | from 5.1: `24·mono ≥ n(n−1)(n−5)`; `n=0`: 0 = 0 with `n` even | bound true; equality clause false at 0 | C03 |
| 5.3 Schwenk (headline) | `n = 0..15`; `n = 3` construction | Lean formula gives 0,0,0,0,0,0,2,4,8,12,20,28,40,52,70,88; `n=3`: degrees 1,1,0, count 0 | true; matches the README's list | none |
| 6.0, 6.1 books (sampled, headline) | `n = 0, 1`; `N = 4n+2` | `B₀=K₂`: 2 ≤ 2; `B₁=K₃`: 6 ≤ 6; counting gives `N − 5 ≤ 4(n − 1)`, i.e. `4n−3 ≤ 4n−4`, contradiction | true; source not read | none |
| 6.2 Paley equality (headline) | `n = 0, 1, 2` | `n=0`: `IsPrimePow 1` false; `q=5`: 6; `q=9`: 10; `λ = n−1`, complement's edges also `n−1` common neighbours | true | none |
| 7.1 two-path bound | star colouring at `p`, `N ≥ 4`; `m=n=2` | fixed `p`: pair covers ≤ 3 < `N`; over all `p`: leaf pair covers `N`; bound 2 ≤ 2 | theorem true, route false | R01, C01 |
| 7.2 Gerencsér–Gyárfás (sampled, headline) | `(2,n)`, `(3,3)`, `(4,4)`; conversion | `n`, 3, 5; source `g(k,l) = k + ⌊(l+1)/2⌋` with `k=n−1`, `l=m−1` gives `n−1+⌊m/2⌋`; colouring has `n+⌊m/2⌋−2` vertices | true; Theorem 1 p. 168 read | C02 |
| 8.1 odd cycles (sampled, headline) | `(3,3)`, `(3,4)`, `(5,5)` | excluded, 6 ≠ 5; 7; 9; lower bound `2(n−1)+1` from 1.1 | consistent; source not read | none |
| 8.2, 8.3 cycles (headline) | `(4,4)`, `(6,6)`, `(4,5)`, `(4,7)`, `(4,6)` | excluded; 8; `max(6,7) = 7`; `max(8,7) = 8 = n+1`; 7 = `n+1`; colouring has `n+m/2−2` vertices | consistent with the Checks | none |

- Downstream use: `R(T, Kₘ) = (n − 1)(m − 1) + 1`, 5 clauses: two-colour number → 0.5; tree → Mathlib `SimpleGraph.IsTree`; `Kₘ` in the universe of `T` → `ULift` in Lean; `m ≥ 1` → stated; value → 1.1, 2.1, 0.2.
- Downstream use: `R(Cₘ, Cₙ)` for `3 ≤ m ≤ n`, 4 clauses: number → 0.5; `cycleGraph` → Mathlib; three parity rows with their exclusions → 8.1–8.3; copies as cycles → Mathlib `cycleGraph_isContained_iff`.
- Source locators checked against the text: 5 in Gerencsér–Gyárfás (Theorem 1, conditions (i)–(iii), the footnote, the extremal example, the edge-count convention); 1 wrong (C01). DS1, Cockayne–Lorimer (both) and Chvátal: 0 read.
- Library declarations opened at the pins: 31 (Mathlib `EdgeLabeling.lean`, `Copy.lean`, `Clique.lean`, `Hasse.lean`, `CycleGraph.lean`, `Star.lean`, `Coloring/Vertex.lean`, `Acyclic.lean`, `Circulant.lean`, `DegreeSum.lean`, `GaloisField.lean` and others; Tau Ceti `Ramsey/Basic.lean`, `Coloring/EdgeLabeling.lean`, `Paley/Basic.lean`); every name the README cites exists under the file it gives.
- Cross-roadmap citations resolved: no `*Needs:*` line cites another roadmap, so no citation table is owed; the scope section's RamseyNumbers, StructuralRamseyAndTopologicalDynamics §2.4, LovaszLocalLemma, PaleyGraphsAndCharacterSums and DenseGraphLimits (completed) all exist.
- Automatic checks: all passed; dependency check `0 problem(s)`; section check `0 finding(s)`. Elaboration: `sorry` the only warning; the one-tactic probe (`rfl`, `simp`, `simp` with the definitions unfolded, `omega`, `infer_instance`) closed none of the 36 theorems; elaborated signatures compared with the README, no binder lost.

Overlap check: read RamseyNumbers, LovaszLocalLemma, GraphColouring; nothing shared (RamseyNumbers lists non-complete graphs as outside its scope on main and hands them here in this pull request).
- Filed text: none found.

Source independence: 6 passages compared with 1 source (Gerencsér–Gyárfás), none shared; largest share DS1, about 15 of 21 locators; contents of DS1 not compared, its text could not be read.

Research link: the targets are the exact graph Ramsey values recorded in Radziszowski's survey (EJC DS1): Chvátal 1977, Burr 1981 (goodness), Cockayne–Lorimer 1975, Gerencsér–Gyárfás 1967, Rosta 1973 and Faudree–Schelp 1974, Rousseau–Sheehan 1978; rests on the README's references and the one paper read.

Scope: mainstream mathematics — Gerencsér–Gyárfás, Ann. Univ. Sci. Budapest 10 (1967), read; Cockayne–Lorimer, J. Aust. Math. Soc. 19 and Canad. Math. Bull. 18 (1975), Chvátal, J. Graph Theory 1 (1977), Radziszowski, Electron. J. Combin. DS1: venues confirmed by DOI resolution to the publishers; author's Lean Pool libraries carry no headline.

## Filed text

Filed text: none found.

## Not verifiable

- DS1 (all fifteen locators, and the existence and date of revision 18): the journal's host is not one the sources service reads, and the author's page was refused as not naming the author.
- Cockayne and Lorimer, both papers (the Theorem on p. 252; Theorem 1, p. 31): the publisher's host is in no licence class.
- Chvátal 1977 (the statement of 2.2): the publisher's page refused the request.
- Károlyi and Rosta 2001, Rousseau and Sheehan 1978, Rosta 1973, Faudree and Schelp 1974: paywalled or not attempted beyond the DOI; cited by the README without locators.
- Ownership against the Lean Pool libraries named under "Prior formalisations": not opened.

## Source issues

- none

## For the human reviewers

- Licence: the README's "Prior formalisations" names the Lean Pool libraries `FiniteRamsey`, `RamseyReservoir` and `GoodmanSupersaturation` (Apache 2.0), which the description calls the author's own; they were not opened, so `Suggested.lean` was not compared with them.
- Not tested: DS1 carries the largest share of the locators (about 15 of 21) and could not be read; wording and arrangement were not compared with it.
