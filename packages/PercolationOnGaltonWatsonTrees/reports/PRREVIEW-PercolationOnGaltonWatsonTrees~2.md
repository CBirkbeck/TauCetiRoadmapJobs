# Review of PercolationOnGaltonWatsonTrees (pull request #6615 at d1b12ca)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 95 lines changed since `bf6ef7d` found no finding, no small correction and no format note. The one small correction and the two format notes of the previous review are repaired, the changed passages (the bullet of 5.2, the route of 3.5 at `m = ∞`, the convention on conditioning on a discrete value, the notation `BGW_ν`, one outside credit) were recomputed and are right, and the title and description agree with this head. Two points remain for the human reviewers: the single source and the outside Lean developments.

## Previous findings

- C01 — repaired: 5.2 now reads "If `q < 1`, `reducedLaw ν` is a probability measure with mean `m`, no mass at `0` and generating function `f*(s) = …`; if `q = 1`, it is the zero measure"; the docstring of `reducedLaw` says the same.
- N01 — repaired: the contract for `bgwLaw_isFinite` lists §§2.3, 3.2, 3.4, 3.5, 4.2, 5.1, 5.2, which are exactly the sections whose *Needs:* lines cite BienaymeGaltonWatsonTrees §3.3 for it (4.1 cites §3.3 for the generation sizes).
- N02 — repaired: the README (How to read the build) and the module docstring say the three proofs are "to be moved to the library with the definitions".

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 5.2 bullet on `reducedLaw ν` | `ν=(¼,¼,½)`, `q=½`; `ν=½δ_0+½δ_1`, `q=1`; `ν{0}=0`; `m=∞`, `q<1` | `f(½+½s)=½+⅜s+⅛s²`, `f*=¾s+¼s²`, mean `5/4=m`, `f*(0)=0`; `thin_0 ν=δ_0`, conditioned on `{0}ᶜ`: zero measure; `f*=f`; mean `(1−q)·∞/(1−q)=∞` | agrees | none |
| 3.5 route, `p_c m ≤ 1` | `m=∞`; `m=5/4`; `m≤1` | `p_c=0`, `0·∞=0≤1`; `p_c=4/5`, `p m=1`; tree finite a.s., `θ≡0` | agrees | none |
| Conventions, "given" a discrete value | `IsBGW` as copied; `ν{k}=0` | the branching property is asked only for `k` with `ν{k} ≠ 0`; a null value has the zero conditional measure and weight `ν{k}=0` in the sums of 2.2, 5.1, 5.2 | agrees | none |
| contract of `bgwLaw_isFinite` | the nine *Needs:* lines citing §3.3 | 2.3, 3.2, 3.4, 3.5, 4.2, 5.1, 5.2 use `BGW_ν(T finite)=q`; 4.1 uses `isGaltonWatson_generationSize` only; 3.3 does not cite §3.3 | agrees | none |
| credit to formal-papers-2021 | `SubtreeMoments.lean` at commit `44d59df` | `offspringMean_thinnedOffspringPlusLaw (μ : Measure ℕ) [IsProbabilityMeasure μ] (hμ : Integrable …) (hp0) (hp1)`, conclusion `offspringMean μ * p` | as the README now describes | none |

The rows for the statements the change does not touch stand as in the previous review, of `bf6ef7d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions (conditioning), 2.2, 5.1, 5.2 | BienaymeGaltonWatsonTrees §3.2 | yes (main) | yes | branching property conditioned on root degrees of positive probability; uniqueness for probability measures |
| 2.3, 3.2, 3.5, 5.2 | BienaymeGaltonWatsonTrees §3.3 | yes (main) | yes | `bgwLaw_isFinite` |
| 5.2 | BienaymeGaltonWatsonTrees §3.1 | yes (main) | yes | `bgwLaw` |
| 3.5 | BranchingNumberAndTreePercolation §3.1, §3.4 | yes (main) | yes | `θ ≡ 0` on finite trees, `criticalProb`; that roadmap is now on main |
| 3.3 | BranchingNumberAndTreePercolation §3.1 | yes (main) | yes | `percolationProb_mono`: `p ↦ θ_T(p)` nondecreasing, used to pass from `θ_T(p_0) = 0` to every `p ≤ p_0` |
| 3.4 | BienaymeGaltonWatsonTrees §3.2, §3.3 | yes (main) | yes | §3.2 branching property and uniqueness (through 3.2 here, and the ray for `ν = δ_1`); §3.3 `bgwLaw_isFinite`, finite with probability `q`, `q = 1` iff `m ≤ 1` and `ν ≠ δ_1` |
| 3.4 | BranchingNumberAndTreePercolation §3.1, §3.2, §3.4 | yes (main) | yes | §3.1 monotonicity; §3.2 cutset bound, its Check gives `θ ≤ pⁿ` on the ray; §3.4 `criticalProb` |
| 5.3 | BienaymeGaltonWatsonTrees §3.1, §3.2 | yes (main) | yes | §3.1 `bgwLaw` is a probability measure; §3.2 independence of the root subtrees given the root degree, for the recursion `q_(n+1) = g(q_n)` |

- Changed passages: all 51 added lines read; 37 of them only replace `GW_ν` by `BGW_ν` (no `GW_` without the `B` remains), and the title names the Bienaymé–Galton–Watson tree as the supplier's does.
- Source locators in the changed passages (LP p. 141, (5.7), Proposition 5.6 p. 137, Proposition 5.28 (i) p. 156, Theorem 5.29 pp. 158–159): unchanged from the head the previous review read, where each was read at its printed page.
- Library and outside declarations opened: the copied `IsBGW` and `reducedLaw` in `Suggested.lean`; one outside file (the row above).
- Automatic checks: all passed at this head. Dependency check: `depcheck: 37 roadmaps, 141 edges, 0 problem(s)`. No change outside the folder against the merge base with main.
- Elaboration: `Suggested.lean` elaborates with 13 `sorry` warnings and nothing else; the diff changes two docstrings there and no statement.
- Title and description read against this head: the folder is added (1139 lines, 37 declarations), both suppliers are on main as the description says, and its Prior work paragraph has the reworded credit; nothing contradicted.

Overlap check: read BranchingNumberAndTreePercolation, BranchingProcessesAndRandomGraphs, BienaymeGaltonWatsonTrees, KestenStigumAndCriticalBranching, TransienceOfInfiniteNetworksAndTrees; nothing shared (as in the previous review; the change adds no object, and no other open pull request changes this folder or drops an id it cites).

Source independence: changed passages only; 3 passages compared with 1 source (the bullet of 5.2, the route of 3.5, the convention on conditioning), none shared; largest share LyonsPeres, 15 of 15 locators; contents not compared again (no layer added, removed or reordered).

Research link: Layers 2–3 are Lyons (1990), `p_c = 1/m` and `br T = m` for Galton–Watson trees; 5.3 is Pakes–Dekking (1991); both as given in Lyons–Peres (2016), Propositions 5.6, 5.9, Corollary 5.10, Proposition 5.28, Theorem 5.29. Rests on the README and on the text of the book.

## Not verifiable

- The descriptions of the outside Lean developments under "Prior formalization" other than the one reworded here (perclib, PaperLib, atlas-lean, lean-fractal-geometry, and the second formal-papers-2021 statement): not opened.
- Lyons (1990), Hawkes (1981) and Pakes–Dekking (1991): cited through Lyons–Peres only; the originals were not read.

## Source issues

- none

## For the human reviewers

- Scope and sources: every locator of the README (15 of 15) points into one book, Lyons–Peres, Chapter 5, read on an author's page (version of 19 August 2026); the three articles in References are cited through it.
- Licence, not tested: README "Prior formalization" credits outside Lean repositories for results that 1.1, 1.2 (proved in `Suggested.lean`) and 5.1–5.2 overlap; one credited statement was opened (formal-papers-2021, as described), the others were not compared with the Lean text.
