# Review of TopologicalCombinatorics (pull request #6610 at fbe0c50)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 223 changed lines since `f1961a4`. Accepted: no finding. The new Layer 6 (the Hex board and the `d`-dimensional Hex theorem) was checked in full: the route from Brouwer's theorem was re-derived step by step, the statement and every count in the Checks were recomputed by exhaustive enumeration, all eight locators into Björner–Matoušek–Ziegler were read at the text, and `Suggested.lean` elaborates with `sorry` as its only warning. There is no small correction and one format note, on untouched text; the human reviewers are told that Layer 6 names no consumer and that Gale's article was not opened.

## N01 — Untouched text: `README.md`, Conventions, "Dimensions" says "rank" where `finrank` is meant

The sentence "Mathlib sets the rank of an infinite-dimensional space to `0`" (line 100) is true of `Module.finrank` only; `Module.rank` of such a space is an infinite cardinal. It would read "Mathlib sets `finrank` of an infinite-dimensional space to `0`". The pull request did not write this sentence; it is for a separate change.

## Verified sound

Earlier remarks against this head:

- The earlier format note (Conventions, "rank" for `finrank`): not repaired; the sentence "Mathlib sets the rank of an infinite-dimensional space to `0`" stands unchanged at line 100, in text this pull request does not touch or affect. Repeated above as N01, not blocking.

The README at the merge base against the head: Layers 1–5 keep their ids, titles and items line for line (0 headings removed, 0 Lean declarations removed or restated); Layer 6 is new with a new id.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions, `hexBoard n` | `d = 0`; sides `(2,2)`; `n j = 0` | `card = 1` for `d = 0` and `9` for `(2,2)` (both by `decide` on a probe copy); a side `0` gives one layer | holds | none |
| 6.1 `HexAdj` | `u = w`; swap; `(1,1)` against `(0,2)`, `(2,0)`, `(0,0)`, `(2,2)` | reflexive (difference `0`), symmetric (the two disjuncts swap); differences `(−1,1)`, `(1,−1)` rejected, `±(1,1)` accepted | holds; Lean body equals the prose | none |
| 6.1 neighbour count | centre of the side-2 board, `d = 1, 2, 3, 4` | 2, 6, 14, 30 against `2(2ᵈ − 1)` = 2, 6, 14, 30; the two sign classes are disjoint off `0` | holds | none |
| 6.1 Freudenthal bullet | `w − u = e_S`, `S ≠ ∅` | take `z = u` and `σ` listing `S` first; conversely two vertices of one simplex differ by a `0/1` vector | holds | none |
| 6.2 `hex_theorem`, statement | `d = 0`; `d = 1`; a side `0`; sides (0,0), (0,2), (1,1), (2,2), (1,3), (3,3), (2,4), (0,1,1), (1,1,1), (1,1,2) | `d = 0`: `Fin 0` empty, no colouring, vacuous; 2, 8, 16, 512, 256, 65536, 32768, 81, 6561, 531441 colourings, 0 without a chain | holds | none |
| 6.2 Lean signature | `#check @hex_theorem` | `∃ i m p, (∀ k ≤ m, p k ∈ hexBoard n ∧ c (p k) = i) ∧ p 0 i = 0 ∧ p m i = n i ∧ ∀ k < m, HexAdj …`; no binder lost | equals the README statement | none |
| 6.2 step 1, signs | `s v = 1` at `v i = n i`; `s v = −1` at `v i = 0` | first gives a joining chain, second gives the one-point chain; so `v + s v · eᵢ` stays in `[0, n i]` | sound | none |
| 6.2 step 2, ceilings | `a = ⌊a⌋ + r`, `t < r`, `r ≤ t < 1`; `r = 0` | `⌈a − t⌉ = ⌊a⌋ + 1`, then `⌊a⌋`; integral `r(⌊a⌋+1) + (1−r)⌊a⌋ = a`; `−1 < x j − t ≤ n j` gives ceiling in `[0, n j]` | sound | none |
| 6.2 step 3, Lipschitz | integer `m` in `[a − t, a' − t)` | `t ∈ [a − m, a' − m)`, total measure in `[0,1)` at most `a' − a`; bound `n i · ∑ⱼ |x j − x' j|` | sound | none |
| 6.2 steps 4–5 | Brouwer hypotheses; `d ≥ 1` | `K` compact, convex, nonempty, span finite-dimensional; `i`-th coordinate of `F x − x` is `σᵢ · |{t : c (u x t) = i}|`, the sets cover `[0,1)` | sound | none |
| 6.2 remark on interpolation | `x = z + r`, `r ∈ [0,1)ᵈ` | `u x t = z + e_{j : r j > t}`, a decreasing chain with weights the gaps of the sorted `r j` | holds | none |
| 6.2 Check, axis-only adjacency | sides (1,1), (2,2) | 2 of 16 and 118 of 512 colourings without a chain | as stated | none |
| Tau Ceti contract | `brouwerFixedPoint_compactConvex_continuousOn` opened | `[FiniteDimensional ℝ (span ℝ C)]`, `IsCompact C`, `Convex ℝ C`, `C.Nonempty`, `ContinuousOn f C`, `MapsTo f C C` ⊢ `∃ x ∈ C, IsFixedPt f x` | as the README describes | none |
| Sampled targets 1.1–5.1 | not in the change | untouched and unaffected: no changed passage alters a statement they use | outside this review | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.1, 6.2 | no other roadmap | — | — | the `*Needs:*` lines cite only 6.1, Mathlib and Tau Ceti declarations, all opened at the pins |

- Source locators checked against the text: 8 of 8 into Björner–Matoušek–Ziegler, arXiv:1409.7890v2 (Theorem 1.1 p. 4, Definition 1.2 p. 5, Theorem 1.3 p. 6, its proof pp. 6–7, the derivation from Brouwer p. 9, §1.3 pp. 10–11, the notes naming Gale p. 11, Exercise 13 p. 12); printed page numbers read from the page feet.
- Library declarations opened at the pins: 10 in Mathlib (`Fintype.piFinset` in `Mathlib/Data/Fintype/Pi.lean`, `Int.ceil`, `Int.measurable_ceil`, `intervalIntegral`, `LipschitzOnWith.continuousOn`, `isCompact_univ_pi`, `isCompact_Icc`, `convex_pi`, `convex_Icc`, `Convex.set_average_mem`, each in the file the README names) and 1 in Tau Ceti (`TauCeti/AlgebraicTopology/Singular/BrouwerFixedPoint.lean`).
- Duplication by object: no Hex board, Hex adjacency or Hex theorem in the pinned Mathlib or Tau Ceti, in any roadmap on main or at any open head.
- Outside formalizations named in the scope section, opened: `AhlbergHoffman.Strict.Improvement.hexBoard` (two colours, six neighbours, lists over `Fin (m+1) × Fin (n+1)`), the two strategy-stealing theorems and `exists_zero_poincare_miranda_unitCube` of PaperLib, and `weaker_cubical_sperner`; each is as the README describes it.
- Dependency check: `depcheck: 36 roadmaps, 137 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder. The other open pull request that touches this folder (#5417) merges cleanly with this one.
- Elaboration: `Suggested.lean` elaborates with ten `sorry` warnings and nothing else; no `set_option`, no sorry'd data. The one-tactic probe (`simp` with the definitions unfolded, `rfl`, `decide`, `aesop`) does not close `hex_theorem`. `#check @` of the three new declarations agrees with the README; nothing changed.
- Automatic checks: all passed on this head.
- The pull request's title and description agree with the head: one layer added, two definitions and one theorem (ten sorried theorems, nine before), Layers 1–5 untouched, Brouwer's theorem now consumed.

Downstream use: `hex_theorem`, 5 clauses: the board → 6.1 `hexBoard`; the colouring → a function to `Fin d`; adjacency → 6.1 `HexAdj`; the chain → a sequence `ℕ → (Fin d → ℤ)` with a length; the two faces → coordinates `0` and `n i`.

Overlap check: read FairDivision, GraphColouring, LovaszThetaFunction; nothing shared.

Source independence: changed passages only; 6 passages compared with 1 source (the adjacency of 6.1, the statement of 6.2, step 1, step 5, the out-of-scope sentence, the headline bullet, against `bmz` Definition 1.2, Theorems 1.1 and 1.3, p. 9 and §1.3), none shared; largest share in the change Björner–Matoušek–Ziegler, 8 of 8 locators; contents compared with its §1: independent (Layer 6 takes Definition 1.2 and one implication of §1.2 on a different board, by a different route; the converse implication and §1.3 are excluded).

Research link: Layer 6 is the `d`-dimensional Hex theorem that Gale (1979) and Björner–Matoušek–Ziegler (2017) show equivalent to Brouwer's fixed-point theorem; Layers 2–5 are the Tucker, Kneser and Borsuk–Ulam results of Ziegler (2001), Prescott–Su (2005) and Roldán-Pensado–Soberón (2020). Rests on the README's sources; Björner–Matoušek–Ziegler read.

## Not verifiable

- Gale, *The game of Hex and the Brouwer fixed-point theorem* (1979): named without a locator and not opened; nothing in Layer 6 rests on it.
- The Springer (2017) printing of Björner–Matoušek–Ziegler: the README cites the pages of arXiv v2, which is the version read.
- "copied into several other repositories" (scope section, of the cubical Sperner lemma): not checked.

## Source issues

- **Misprint** in Björner–Matoušek–Ziegler (arXiv:1409.7890v2) at Theorem 1.3, p. 6: the source says the board is `H(d, n)`; it should be `H(n, d)`, as in Definition 1.2; affects nothing.

## For the human reviewers

- Scope: Layer 6 names no downstream consumer in the README; its sources are one book chapter (Björner–Matoušek–Ziegler, read) and Gale's Monthly article (named, not opened).
- Licence: the scope section credits four outside formalizations (FPP-Geodesics, PaperLib, fixed-point-theorems-lean4). `hexBoard` is a theorem name in FPP-Geodesics and a definition here; the statements share no carriers.
- AI use: the description says the layer was drafted and reviewed by Claude agents and that the author read both files.
