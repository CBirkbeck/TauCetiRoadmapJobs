# Review of TightBindingAlphaModelDimensionlessConstants (pull request #3912 at 7c1eabb)

**Verdict:** needs changes

**Summary.** Changes are needed for one finding, and it is four words: the new docstring of 6.3 says that `-m` is not an eigenvalue of the staggered chain "when `t ≠ 0`", which is false at `m = 0` (then `-m = m = 0` is the eigenvalue the theorem itself exhibits); the README has the right hypothesis, `t ≠ 0` and `m ≠ 0`. The previous finding on "the gap is exactly `2 |m|`" is repaired in the heading, the README and the description, and the four small corrections and the format note of the previous report are all repaired. There is one small correction (the same omission in the description) and one format note; the scope questions for the human reviewers stand.

## R01 (P2) — The docstring of 6.3 says `-m` is not an eigenvalue when `t ≠ 0`; at `m = 0` it is

The docstring of `exists_staggeredPathHamiltonian_mulVec_abs_eq` (`Suggested.lean`, line 336) reads "`-m` is not an eigenvalue when `t ≠ 0`". The README's 6.3 states the same fact with the hypothesis "when `t ≠ 0` and `m ≠ 0`", so the two files disagree, and the docstring's version is false: for odd `N` and `m = 0` the vector `pathSinVec N ((N + 1) / 2)` lies in the kernel of `openChainAdj N`, so `0 = m = -m` is an eigenvalue of `staggeredPathHamiltonian t 0 N` for every `t`. Computed at `N = 3`, `t = 1`, `m = 0`: the characteristic polynomial vanishes at `0`. With `m ≠ 0` the claim holds (`χ(-m) = 2, -4, 6` at `N = 1, 3, 5`, `t = m = 1`; `27.03` at `N = 7`, `t = 1.3`, `m = -0.7`). The wording suggested in the previous report had the same omission.

Smallest change: end the docstring "(by the eigenvalue `m`; `-m` is not an eigenvalue when `t ≠ 0` and `m ≠ 0`)", as the README has it. The Lean statement is true as it stands, `m = 0` and `t = 0` included.

## C01 — The description repeats the claim without `m ≠ 0`

The Layer 6 bullet of the description says "`-m` is not an eigenvalue when `t ≠ 0`, so the spectrum-free interval around `0` is wider than `2 |m|`". At `m = 0` the value `0` is an eigenvalue and there is no spectrum-free interval around it. Write "when `t ≠ 0` and `m ≠ 0`".

## N01 — A stray "and" in the summary's list of layers

The summary (README line 3) reads "…; and (4) as a linear-algebra prerequisite … ; (5) … ; and (6) …": the "and" before (4) is left from the five-item list.

## Previous findings

- R01 — repaired, with the new omission of R01 above: heading "The bound `|m| ≤ |E|` is attained for odd `N`"; README "Only `m` is attained: `-m` is not an eigenvalue when `t ≠ 0` and `m ≠ 0`"; the docstring drops `m ≠ 0`.
- C01 — repaired: "six connected layers … and (6) the staggered-mass chain `m S − t A(P_N)`, whose eigenvalues satisfy `|m| ≤ |E|`, with equality attained for odd `N`"; the ownership bullet names the Layer 5 and 6 objects.
- C02 — repaired: the ten docstrings now carry "(sanity check of the definitions)".
- C03 — repaired: "*Needs:* 1.2 (at `j = (N + 1) / 2`, where `pathSinVec N j` is `1` at the vertex `0`), 6.1 (for 6.2 and 6.3), and Mathlib (…)".
- C04 — repaired: "*Consumers:* `TightBindingAlphaModel` 1.1 (its `CM` is `massConstantSq` of 5.2)."
- N01 — repaired: `dotProduct_self_eq_zero`, root namespace in `Mathlib/LinearAlgebra/Matrix/DotProduct.lean` at the pin.
- Question on Kogut–Susskind — answered in the text: "cited for the staggered mass term only; the statement for the open chain with odd `N` is the computation of 6.1–6.2 above".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 6.3 `exists_staggeredPathHamiltonian_mulVec_abs_eq` (Lean statement) | `(N,t,m) = (1,1,1), (3,1,1), (5,1,1), (7,1.3,−0.7), (3,1,0), (3,0,1), (5,0,1)`, `v = pathSinVec N ((N+1)/2)` | `χ(m) = 0` in all seven; `‖Hv − mv‖∞ ≤ 5.2e-16`; `v₀ = 1`; odd-vertex entries `≤ 3.7e-16` | true, degenerate `t`, `m` included | none |
| 6.3 README: `-m` not an eigenvalue for `t ≠ 0`, `m ≠ 0` | same instances | `χ(−m) = 2, −4, 6, 27.03` in the four with `t, m ≠ 0`; argument: `Hv = −mv ⇒ t²A²v = 0 ⇒ Av = 0 ⇒ Sv = v ⇒ m = 0` | true | none |
| 6.3 docstring: `-m` not an eigenvalue for `t ≠ 0` | `(3,1,0)` | `χ(−m) = χ(0) = 0` | false at `m = 0` | R01 |
| 6.3 README: interval `(-√3, 1)` at `N = 3`, `t = m = 1` | scan of `χ` on the interval, 2001 points | `χ(−√3) = χ(1) = 0`, no sign change inside; width `2.732 > 2`; general width `1 + √(1 + 4 sin²(π/(N+1)))` = `2.732, 2.414, 2.259` at `N = 3, 5, 7` | true | none |
| *Needs* of Layer 6: `pathSinVec N j` is `1` at vertex `0` for `j = (N+1)/2` | `N = 1, 3, 5, 7` against the definition `sin(π j/(N+1)·(x+1))` | `sin(π/2) = 1` | true | none |
| 6.2 "`(-|m|, |m|)` carries no spectrum" (cited by 6.3) | the seven instances | no root of `χ` strictly between `±|m|` | true | none |

The rows for the untouched statements stand as in the previous review, of `7e61375`.

- Source locators checked against the text: 0 new; the one locator in a changed passage (Kogut–Susskind 1975, at 6.3) could not be read.
- Library declarations opened at the pin: `dotProduct_self_eq_zero` (`Mathlib/LinearAlgebra/Matrix/DotProduct.lean`), `SimpleGraph.pathGraph_adj` (`Mathlib/Combinatorics/SimpleGraph/Hasse.lean`), `SimpleGraph.transpose_adjMatrix` (`Mathlib/Combinatorics/SimpleGraph/AdjMatrix.lean`).
- Cross-roadmap citations resolved: `GraphSpectra` 2.6 on main; `TightBindingAlphaModel` 1.1 at its open head, which defines `CM d = CoherenceConstantSq d - 1`.
- Dependency check: `depcheck: 51 roadmaps, 205 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Elaboration: `lake env lean` on `Suggested.lean`: 36 `sorry` warnings and no other message; no `set_option`. The diff changes docstrings only, so no elaborated type changed.
- Pull request text read against the head: six layers, the attained bound and the Kogut–Susskind scope are described as at the head; the one sentence at fault is in C01.
- The seeded sample falls in the changed passages at 6.3 only (rows above).

Overlap check: read TightBindingAlphaModel, GraphSpectra; the path spectrum is owned by GraphSpectra 2.6 and cited here; `coherenceConstantSq` and `massConstantSq` are owned here, and the consumers line now says that `CM` of TightBindingAlphaModel 1.1 is `massConstantSq` of 5.2; nothing else shared.

Source independence: changed passages only; 3 passages compared (the 6.3 paragraph, its source line, the summary's clause (6)), with no source text available for them (Kogut–Susskind not read); the passages are the roadmap's own computation. Largest share physlib, 12 of 15 source locators, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layer 6 is the staggered-mass term of Kogut–Susskind 1975 (README; text not read). Layer 1.2 is the path spectrum of Brouwer–Haemers 2012, §1.4.4 (read). For `C_N(d)` and Layer 5 no refereed source was found; the only prior statement read is the 2026 physlib formalisation.

## Not verifiable

- Kogut–Susskind, Phys. Rev. D 11 (1975): paywalled, not in the sources cache; that it contains the staggered mass term it is now cited for was not checked.
- Ownership against open pull requests: the overlap lists and `TightBindingAlphaModel` were read; the other open roadmaps were not read in full.

Automatic checks set aside as false positives: the name `mandelstamTammRatio_maxCurrentState` in the source line of 5.4 was read as a declaration this roadmap claims; it is a declaration of physlib, cited as the source.

## Source issues

- none

## For the human reviewers

- **Scope.** Layers 3 and 5 (`C_N(d)`, the "mass constant", the "unified lattice gap") cite no refereed source; the only prior statement found is `PhyslibAlpha/CondensedMatter/TightBindingChain/` in physlib (2026).
- **Scope.** The one named consumer, `TightBindingAlphaModel` (open), calls its framework new definitions with no external source. Layers 4 and 6 are cited by no roadmap, this one included.
- **Scope.** The Conventions (README line 11) attach a physical reading, "for a Yukawa coupling `y` … `m = y * v`", that no statement uses.
- **Licence.** `maxCurrent` and `mandelstamTammRatio` carry the names of physlib's `Current/SpeedLimit.lean` and `Current/MandelstamTamm.lean`, and `coherenceConstantSq d` equals its `uncertaintyRatioSqForm (d + 1)`; the file headers read state Apache 2.0.
- **Duplication ahead of the pin.** Tau Ceti's main branch has `TauCeti.pathSinVec`, `adjMatrix_pathGraph_mulVec_pathSinVec` and `largestEigenvalue_pathGraph_four` (README 1.2 up to `-t`, and 1.3); the pinned Tau Ceti does not.
- **Not tested.** Kogut–Susskind 1975 could not be read; the wording of Layer 6 was not compared with it.
