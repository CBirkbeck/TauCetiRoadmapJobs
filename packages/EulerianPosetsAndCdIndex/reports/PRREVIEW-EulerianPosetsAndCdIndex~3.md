# Review of EulerianPosetsAndCdIndex (pull request #6060 at abb8baf)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 111 changed lines since `d091f12`. Accepted: the four new sections (1.2 flag vectors, 2.5 Möbius functions of subposets, 2.6 simplicial posets, 3.5 the affine span of flag h-vectors) were recomputed on small posets and read against Stanley's *Enumerative Combinatorics* volume 1 at their locators, and every statement, Check and citation of the changed text holds. There is one small correction (three bookkeeping lines that the new sections leave out of date) and one format note (3.5 has no locator), neither blocking. The single-textbook basis is left to the human reviewers.

## C01 — The Layer 2 dependency line, the Mathlib contract list and the convention on gradings do not mention the new sections

A reader who uses the closing lists to see what a section rests on is told nothing about 2.5, 2.6 and 3.5, and is told that gradings start in Layer 2. The Dependencies of Layer 2 (line 331) read "Layer 1 (1.1, for 2.1–2.3)", while 2.5 and 2.6 each have `*Needs:* 1.1`. Under "From Mathlib" (lines 562 and 566) `GradeMinOrder`, `grade`, `IsChain`, `Finset.image`, `Nat.card` are listed for "the conventions", although the flag vectors that use them are now 1.2, and `affineSpan` and `AffineSubspace.direction`, which the needs line of 3.5 names, are absent. The convention "Layers 2 and 3 add a `BoundedOrder` and a `GradeMinOrder ℕ` instance" (line 55) is no longer the whole truth, since 1.2 in Layer 1 assumes both.

The smallest change: "Layer 1 (1.1, for 2.1–2.3, 2.5, 2.6)"; "1.2" in place of "the conventions"; `affineSpan`, `AffineSubspace.direction` (`Mathlib/LinearAlgebra/AffineSpace/AffineSubspace/Defs.lean`) added for 3.5; and "Section 1.2 and Layers 2 and 3 add …" in the convention.

## N01 — Section 3.5 states the affine dimension without its locator

The sentence this change removes from Scope cited [EC1, Thm. 3.17.2] for the dimension `F_n − 1`; the new 3.5 states the result and derives it from 3.4 but cites nothing. Theorem 3.17.2 states both dimensions; adding "([EC1, Thm. 3.17.2])" to the statement of 3.5 would keep the locator.

## Previous findings

The previous review of this folder was written for the pull request that added the roadmap (at its head `eea52ba`) and accepted it with no finding, no small correction and no format note open; there is nothing for this head to repair.

## Citations of other roadmaps in the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 Flag vectors | PPartitionsAndBinomialPosets §1.2 | yes, in this pull request (`TauCetiRoadmap/PPartitionsAndBinomialPosets/README.md`, "1.2 Rank-selected subposets and the flag vectors") | yes: its first bullet proves that `α(S)` is the number of maximal chains of `P_S` for `S ⊆ {0, …, n}` | a pointer to a consumer, not a supplier citation: no `*Needs:*` line names it, and that roadmap's own needs line cites this §1.2 |
| Scope and ownership | PPartitionsAndBinomialPosets §§1.1–1.2 | yes, in this pull request | yes: §1.1 defines Stanley's `Z(P, x)` of an arbitrary finite poset through `P̂`; §1.2 defines `P_S` | its Scope hands chain counts, flag-vector definitions, simplicial posets and both spans back to this roadmap: one owner each |

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 1.2 `α(∅) = β(∅) = 1`; `α(S) = 0` if `S` has an element `> n` | one-element poset; 2-chain; `B_2`; 3-chain | empty chain only: `1`, `1`. 2-chain: `α({2}) = 0`, `β({2}) = 0 − 1 = −1`. `B_2`: `α({1}) = 2`, `β = 1`. 3-chain: `1`, `0` | holds; Checks true | none |
| 1.2 against EC1 §3.13 | `S = {1,2}` in `B_3` | chains with grade set exactly `S`: `6`; maximal chains of `P_S`: `6` (each rank-1 element lies under a rank-2 one) | same object as (3.52) | none |
| 2.5 Lemma 3.16.4 | `Q = P`; `Q = P \ {t}`; `B_2`, `t` an atom; `B_3`, `Q = {∅,{1},{2},[3]}` | `D = ∅`: `μ_P`. `D ∈ {∅,{t}}`: `μ_P(0̂,1̂) − μ_P(0̂,t)μ_P(t,1̂)`. `B_2`: `0 = 1 − 1`. `B_3`: `D = ∅` gives `−1`, the 4 singletons `+1` each, the 2 two-element chains `{3} < {1,3}`, `{3} < {2,3}` `−1` each: `−1 + 4 − 2 = 1 = μ_Q` | holds | none |
| 2.5 route (Lemma of 2.3 without Eulerian) | read the Lemma's proof | uses Hall's sum in `Q` and in the intervals of `P` and the vanishing of `∑_{D ⊆ R(E)} (−1)^(#D)`; no grade occurs | route valid for bounded `P`, `0̂ ≠ 1̂` | none |
| 2.6 monotone maps `Fin m → P` number `∑ W_i m^i` | `m = 0`; `m = 1`; digon complex at `m = 2`; 3-chain | `m = 0`: `1 = W_0`. `m = 1`: `#P = ∑ W_i`. Digon: pairs `t₁ ≤ t₂`: `1+2+2+4+4 = 13`; `1 + 2·2 + 2·4 = 13`. 3-chain: `3` against `1 + 1 = 2` | holds; negative control true | none |
| 2.6 `t ↦ k` is a `GradeMinOrder ℕ` grading | `s ⋖ t`; `0̂` | `s` has rank `k − 1` in `[0̂, t] ≅ B_k` and `[0̂, s] ≅ B_(k−1)`; `k(0̂) = 0`, the only minimal element | holds | none |
| 2.6 against EC1 Prop. 3.16.2 | Stanley's `Z(P, m) = ∑ W_i (m − 1)^i` | `Z(P, m + 1)` counts multichains `t₁ ≤ ⋯ ≤ t_m`, the monotone maps `Fin m → P`: `∑ W_i m^i` | the counting form is the source's statement | none |
| 3.5 affine dimension `F_n − 1` | `n = 1, 2, 3` | `n = 1`: one vector, `0 = 1 − 1`. `n = 2`: two atoms forced (`μ = m − 1 = 1`), vector `(1,1)`, `0`. `n = 3`: `(1, m−1, m−1, 1)`, a line, `1 = 2 − 1`; linear span `2` | holds; set nonempty (`B_n`), hyperplane `β(∅) = 1` misses `0` | none (N01) |
| 3.4 (cited by 3.5; headline) | `n = 3` | `Q_2`, `Q_3`: `(1,1,1,1)`, `(1,2,2,1)` independent: `2 = F_3` | holds | none |
| 2.3 (its Lemma is cited by 2.5; headline) | `B_3`, `Q = {∅,{1},{2},[3]}` | `μ_Q = 1`; `μ_(Q') = 1`; `(−1)^(3−1) = 1` | holds | none |
| 1.1 (changed sentence "For bounded `P`") | 3-chain | `Z(0̂,1̂; m) = m + (m choose 2)`: `0,1,3,6`; EC1 Prop. 3.12.1(c) needs `0̂`, `1̂` | sentence right | none |
| Headlines 2.1, 2.2, 2.4, 3.1–3.3 (untouched) | `B_3`; octahedron boundary; `Q_m` | `(−x)³ = −x³`; `W = (1,6,12,8)`: both sides are `8x³ − 12x² + 6x − 1`; `Ψ_(Q_m) = aa + (m−1)(ab+ba) + bb = c² + (m−2)d` | unchanged text; rows of the earlier review stand | none |

- Source locators checked against the text this round (EC1, author's version of 15 July 2011): Prop. 3.8.5 (EC1 line 14824), §3.12 and Prop. 3.12.1 (15763–15787), Example 3.12.2 (15826), §3.13 with (3.52)–(3.53) (15837–15854), Prop. 3.16.1 (16630), the definition of simplicial and Prop. 3.16.2 (16639–16646), (3.72)–(3.73) (16647–16663), Lemmas 3.16.3–3.16.4 (16688–16696), Prop. 3.16.5 and Cor. 3.16.6 (16697–16708), Thm. 3.16.9 (16804), Thm. 3.17.1 (16891), Thm. 3.17.2 with the affine span `G_n` (16972–16992): 14 locators, all found with the stated hypotheses. Section 3.2 has no locator (proved in the README).
- Library declarations opened at the pin: `affineSpan` and `AffineSubspace.direction` (`Mathlib/LinearAlgebra/AffineSpace/AffineSubspace/Defs.lean`); the others are unchanged.
- Cross-roadmap citations resolved: 2 (table above). Citing roadmaps read for dropped ids: CombinatorialConvexPolytopes (cites "Conventions (Eulerian)" and 2.2, both kept), MobiusFunctionsOfLattices, GradedPosetsAndGeometricLattices, PermutationStatistics, PPartitionsAndBinomialPosets (cite 1.1, 1.2, 2.6, 3.1, 3.2, all present).
- Record: the README at the merge base has Layers 1–3 with 1.1, 2.1–2.4, 3.1–3.4; the head keeps each under its id and subject and adds 1.2, 2.5, 2.6, 3.5. The flag-vector convention is now 1.2; its clause on maximal chains of `P_S` is stated in PPartitionsAndBinomialPosets §1.2.
- Dependency check: `depcheck: 24 roadmaps, 100 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with 9 `sorry` warnings and nothing else. The change to it is two docstring labels (3.1 → 1.2); no signature changed, so the one-tactic probe and the binder comparison of the earlier review stand (`flagF`, `flagH` keep only `[PartialOrder P] [GradeMinOrder ℕ P]`, which is all their bodies use).
- Automatic checks: all passed at this head; none set aside. The pull request's text on this folder ("flag vectors become a numbered §1.2 …; new §§2.5–2.6 …; §3.5") agrees with the head.
- Headlines: the four of the Summary are unchanged and stated; 3.5 is a corollary of 3.4 and is not among them.

Overlap check: read MobiusFunctionsOfLattices, PeckOrdersAndGaussianUnimodality, SymmetricChainDecompositions, CombinatorialConvexPolytopes, DifferentialPosets, and PPartitionsAndBinomialPosets of this pull request; nothing shared (flag vectors, simplicial posets, the subposet Möbius lemmas and both spans are owned here and cited by the others; Stanley's `Z(P, x)` and rank selection are owned by PPartitionsAndBinomialPosets). The other open pull request that changes this folder merges cleanly with this head.

Source independence: changed passages only: 5 passages (1.2, 2.5, 2.6 with its route, 3.5 with its route, the Scope sentence) compared with 1 source (EC1), none shared beyond formulas and the dozen-word definition of a simplicial poset; largest share EC1, 26 of 26 locators; contents not compared, since the diff adds, removes or reorders no layer.

Research link: the headlines are the generalized Dehn–Sommerville relations and the dimension theorem of Bayer and Billera (1985), the cd-index of Bayer and Klapper (1991) with Stanley's proof (1994), and Stanley's toric h-vector; nonnegativity of the cd-index (Stanley, Karu) is named as the continuation. Rests on the README's References and Scope.

## Not verifiable

- Agreement of the numbering of the author's version of 2011 with the printed 2012 edition: only the author's version was read.
- The sources service did not fetch EC1 again this round (it did not accept the author's page); the text read is the copy of that page already held from the earlier review.

## Source issues

- none

## For the human reviewers

- **Scope.** The roadmap rests on one textbook (Stanley, EC1, Chapter 3); the three research articles in the References are cited from it, not read.
- **Licence.** The EC1 text read is the author's version from the author's page at MIT; this round the sources service declined to classify that address, so the earlier cached copy was used.
- **Licence.** The pull request's description says its roadmaps were written from the book and from AxiomMath/EnumerativeCombinatorics (Apache-2.0). This folder's change adds no Lean declaration and names no file of that repository.
