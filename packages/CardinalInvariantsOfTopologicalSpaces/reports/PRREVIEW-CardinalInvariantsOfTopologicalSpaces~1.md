# Review of CardinalInvariantsOfTopologicalSpaces (pull request #3348 at c72c261)

**Verdict:** needs changes

**Summary.** Changes are needed for one sentence: the route of 3.1 asserts that the open members of a neighbourhood basis of a point form an outer base of that point, which is false under the roadmap's own convention that a neighbourhood basis may have members that are not open. All eleven theorems and six definitions were recomputed at finite and degenerate `κ` and against the source, and no stated result is affected. There is one small correction and there are two format notes, none blocking. The human reviewers have three facts to weigh: one source carries every locator, three primary papers are cited unread, and three outside Lean repositories were not opened in this review.

## R01 (P2) — In the route of 3.1, the open members of a neighbourhood basis need not form an outer base of the point; only the converse holds, and only the converse is used

An implementer who takes the sentence at its word, in the uncountable case of 3.1 (README line 295), is handed a false lemma: "The open members of a neighbourhood basis of `p` form such a family for `{p}` and conversely". The Conventions say that a neighbourhood basis in the sense of `(𝓝 x).HasBasis` "may contain sets that are not open", and the hypothesis of `two_pow_le_mk_of_forall_hasBasis` quantifies over exactly those bases.

Take `p = 0` in `[0, 1]` and the basis of the closed intervals `[0, 1/n]`, `n ≥ 1`. It has no open member, so its open members are the empty family, and the empty family contains no subset of the open set `[0, 1/2)`. The direction the route needs is the other one, and it is true: a family of open sets containing `p`, of which every open `U ∋ p` contains a member, is a neighbourhood basis of `p`, so the hypothesis gives `χ({p}) ≥ κ`.

The smallest change is to that one sentence, for instance: "A family as above for `{p}` is a neighbourhood basis of `p` (and the interiors of the members of any neighbourhood basis of `p` form such a family), so the hypothesis gives `χ({p}) ≥ κ`".

## C01 — The tract does not add `ω` to the character or the pseudocharacter

The Conventions say "Juhász's tract adds `ℵ₀` to every invariant" (README line 50), and 1.1 cites Definitions 1.6–1.9, 1.14, 1.15 and 1.21 "with the convention of adding `ω`" (line 72). A reader who compares `CharacterLE` and `PseudoCharacterLE` with the source finds no such term. As printed, Definitions 1.7, 1.8 and 1.9 (and 1.6) end in `+ ω` (Juhasz1983 lines 297–309), while 1.14 and 1.15 define `χ(X)` and `ψ(X)` as plain suprema of minima (Juhasz1983 lines 335–348).

The source's inequalities still concern infinite bounds, because each product of invariants in 2.15 and in the Corollary of 2.27 contains `s`, `c` or `L`. A wording that would be right: "Juhász's tract adds `ω` to the density, cellularity, Lindelöf degree and spread, so its inequalities concern infinite bounds", with the parenthesis of 1.1 restricted to 1.7–1.9.

## N01 — The notes to Chapters 2 and 3 are on one page

The References give "notes to Chapters 2 and 3 (pp. 153–154)". Both sets of notes are on printed page 153 (Juhasz1983 lines 4534–4562); page 154 begins with the notes to Chapter 4.

## N02 — A name from an outside repository stands in code font like a library name

`TopologicalSpace.IsNetwork` in the prior-formalization paragraph (README line 423) is a declaration of formal-conjectures, not of the pinned Mathlib or Tau Ceti, where a search finds nothing. The sentence says where it lives; writing "its `IsNetwork`" once, without the `TopologicalSpace.` prefix that suggests Mathlib, would remove the ambiguity.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 `CharacterLE` | `κ = 0`; one point; `κ = ℵ₀` | `κ = 0`: `B = ∅` cannot be a basis since `univ ∈ 𝓝 x`, so holds iff `X` empty. `ℵ₀`: equals `FirstCountableTopology`. | sound | none |
| 1.1 `PseudoCharacterLE` | `κ = 0`; finite `κ` | `κ = 0`: `⋂₀ ∅ = univ = {x}`, so `#X ≤ 1`. Finite `κ`: finite intersection of opens, every point open. | sound | none |
| 1.1 `LindelofNumberLE`, `HereditaryLindelofNumberLE` | `κ = 0`; indiscrete 3 points, `κ = 1` | `κ = 0`: `X` empty in both. Indiscrete: families lie in `{∅, X}`, subfamily of size ≤ 1 has the same union. Hereditary form equals the bound on every subspace. | sound | none |
| 1.1 `SpreadLE`, `CellularityLE` | `κ = 0`; discrete `n` points | `κ = 0`: singletons are discrete, so `X` empty; cellular: no nonempty open set, so `X` empty. Discrete `n`: both hold iff `n ≤ κ`. | sound | none |
| 1.2 | empty; indiscrete 5 points, `D` one point; `ℝ ⊇ ℚ` | Empty: `0 ≤ 2 ^ 2 ^ 0 = 2`. Indiscrete: `5 > 2 ^ 2 ^ 1 = 4` (Hausdorff needed). `ℝ`: `𝔠 ≤ 2 ^ 𝔠`. Juhasz1983 lines 482–487. | sound | none |
| 1.3 | empty with `λ = 0` and `λ > 0`; finite `λ`; finite `D`; indiscrete 2 points | Empty: `0 ≤ 0 ^ 0 = 1`, `0 ≤ 0 ^ λ = 0`. Nonempty forces `λ ≥ 1`; finite `λ` or finite `D` gives `D = X`, `#X ≤ #X ^ λ`. Indiscrete: `2 > 1 ^ 1`. | sound | none |
| 1.4 | empty; partition topologies on ≤ 4 points; cofinite on `2 ^ 𝔠` points | Empty: `B = ∅` is a basis, `0 ≤ 1`. Counts 1+4+29+355 = 389 topologies, 1+2+5+15 = 23 regular. Cofinite: `#B · ℵ₀ ≥ #X`, so `#B ≥ 2 ^ 𝔠 > 𝔠`. | sound | none |
| 2.1 | `κ = 0`; finite `κ`; colouring at `κ` infinite | `κ = 0`: `X` empty, `0 ≤ 1`. Finite: discrete, `#X ≤ κ < 2 ^ κ`. Colour `(ξ, η) ∈ K × K`, `κ` colours; homogeneous `H` is discrete with `#H ≥ κ⁺`. Juhasz1983 lines 719–746. | sound | none |
| 2.2 | `κ = 0`; finite `κ`; indiscrete 3 points, `κ = 1` | `κ = 0`: `X` empty. Finite: discrete, singletons cellular, `#X ≤ κ`. Indiscrete: cellularity and character ≤ 1, `3 > 2` (Hausdorff needed). | sound | none |
| 2.3 | `κ = 0`; indiscrete 3 points; route's empty subfamily | `κ = 0`: `X` empty. Indiscrete: `3 > 2 ^ 1`. `𝒱 = ∅` gives `X \ {x} = ∅`, so `⋂₀ ∅ = {x}`. Juhasz1983 lines 600–624, 756–757. | sound | none |
| 2.4 | `κ = 0`; finite `κ`; counts in steps 1–3 | Finite: discrete, singleton cover has no proper subcover, `#X ≤ κ`. `(2 ^ κ) ^ κ = 2 ^ κ`, `κ ^ κ = 2 ^ κ`, `κ⁺ · 2 ^ κ = 2 ^ κ`. Juhasz1983 lines 1025–1026 (p. 31). | sound | none |
| 2.5 | indiscrete on `Set ℝ` | First countable, compact, `2 ^ 𝔠 > 𝔠` points (Hausdorff needed). Both implications to the bounds at `ℵ₀` hold. | sound | none |
| 3.1 | one point, `κ = 1`; empty; cofinite `ℕ`; `ℚ`; outer base versus basis | One point: only basis `{X}`, `2 ^ 1 = 2 > 1`. Cofinite `ℕ`, `ℚ`: all bases infinite, `ℵ₀ < 𝔠`. Closed intervals at `0`: no open member. Juhasz1983 lines 1786–1830. | statement sound; one sentence of the route false | R01 |
| 3.2 | empty; cofinite `ℕ`; `ℚ` | Empty: no nonempty `A`. Cofinite `ℕ`, `A = ℕ`: open sets infinite, no isolated point, `ℵ₀ < 𝔠`. Same for `ℚ`. | sound | none |
| 3.3 | empty; finite `𝒩`; `ℕ ∪ {p}`; cofinite on `ℵ₁` points | Empty: `𝒩 = ∅`, `B = ∅`. Finite: `#X ≤ 2 ^ #𝒩`, discrete, singletons lie in `𝒩`. Infinite: `#Finset M ≤ #𝒩`. Controls: countable network, no countable basis. | sound | none |
| Conventions on the source's `+ ω` | Definitions 1.6–1.9, 1.14, 1.15 | `+ ω` printed in 1.6–1.9; absent in 1.14 and 1.15. | sentence about the source inaccurate | C01 |
| Erdős–Rado as used in 2.1, 2.2 | HanfNumbers `erdos_rado` at `n = 1` | `PartitionRel (succ (2 ^ κ)) (succ κ) 2 κ`: linear order `J : Type u`, colours `D` with `#D ≤ κ`, `K × K` has `κ` elements. | matches | none |

- Source locators checked against the text: 17 (Definitions 1.6–1.9, 1.14, 1.15, 1.21; results 2.4, 2.5, 2.7(b), 2.8(b), 2.9(b), 2.15, 2.16, Corollary of 2.27 at p. 31, 3.11(b), 3.16), plus the notes and three bibliography entries.
- Library declarations opened at the pins: 21 of Mathlib named in the supplier contracts, 2 of Mathlib and 2 of Tau Ceti named in the scope; all exist with the stated content.
- Cross-roadmap citations resolved: 1 (HanfNumbers 0.4 `erdos_rado`, with `PartitionRel` and `iteratedTwoPow`, on main).
- Dependency check output: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: no error, `sorry` the only warning (11 theorems). Elaborated types of all 17 declarations compared with the README statements; no binder lost, nothing changed.
- One-tactic probe (`simp`, `rfl`, `infer_instance`, `simp` with the six definitions unfolded, `exact?`, `aesop`) on a scratch copy: none of the 11 theorems closes.
- Duplication by object: the pinned Mathlib (with `Archive` and `Counterexamples`) and Tau Ceti state none of the eleven theorems; the nearest are `IsClosed.mk_lt_continuum` and `TauCeti.mk_le_continuum_of_secondCountableTopology`, both named in the scope.
- Changes outside the roadmap folder: none. Automatic checks: all passed.

Overlap check: read SorgenfreyLineAndClassicalCounterexamples, RingsOfContinuousFunctions, MetrizationTheorems, ScatteredSpacesAndCantorBendixsonRank, CantorSetAndCompactMetricSpaces (open) and HanfNumbers (main); nothing shared. ScatteredSpacesAndCantorBendixsonRank says in its scope that it does not state the theorem of 3.2, and HanfNumbers owns Erdős–Rado, which is cited here and not restated.

Source independence: 8 passages compared with 1 source (the definitions of 1.1 and the routes of 1.2, 1.3, 2.1, 2.2, 2.4, 3.1, 3.3 against Juhasz1983 at their locators), none shared beyond notation; largest share Juhasz1983, all 17 locators; contents compared with Juhasz1983: independent (Layers 1 and 2 both draw on its Chapter 2, Layer 3 joins 2.8(b) to Chapter 3, and the orders 1.3 → 2.4, 2.1 → 2.3, 3.1 → 3.2 are forced by the *Needs:* lines).

Research link: The headline bounds are those of Čech–Pospíšil (1938), Hajnal–Juhász (1967) and Arhangel'skii (1969) as stated in Juhász (1983); Juhasz1983 lines 1028–1035 ties the last to the open problem on Lindelöf spaces with points `G_δ` (Shelah 1978), which the README scope names. Rests on the source text and the README scope.

## Not verifiable

- The three outside Lean repositories of the prior-formalization paragraph (formal-conjectures, pibase-lean, Math-Formalization) were not opened: what the README says they contain, and that nothing was taken from them, was not checked.
- Arhangel'skii (1969), Čech–Pospíšil (1938) and Hajnal–Juhász (1967) were not read; the README cites them through Juhász, and only their bibliographic data were compared with his reference list.
- Ownership against open pull requests was checked through a search of all open heads for the theorems' names and objects and a reading of the five closest; the others were not read in full.

## Source issues

- none

## For the human reviewers

- **Scope.** Every source locator is into one text (Juhasz1983, Mathematical Centre Tracts 123); the headline theorems date from 1938–1969. The three primary papers are listed in References as cited from Juhász and were not read by the author or by this review.
- **Licence.** The README names three public Lean repositories (Apache-2.0 as it reports) and says an implementer may reuse the network lemmas of two for 3.3. This review did not open them, so the declarations of `Suggested.lean` were not compared with theirs.
- **Licence.** Juhasz1983 was read from the CWI institutional repository, which the sources service classed as institutional; the tract carries a 1983 copyright notice of the Mathematisch Centrum (Juhasz1983 line 24).
