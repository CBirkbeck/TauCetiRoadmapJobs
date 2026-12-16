# Review of PercolationOnGaltonWatsonTrees (pull request #6615 at bf6ef7d)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement was recomputed at the degenerate laws (`δ_0`, `δ_1`, `m ≤ 1`, `m = ∞`, `q = 0`, `q = 1`, `d = 0, 1`), every Check was recomputed and agrees, all fifteen Lyons–Peres locators were read at their printed pages, and every supplier section cited exists and states what is used. There is one small correction (a bullet of 5.2 that needs `q < 1`) and two format notes, none blocking. Three points are left for the human reviewers: the single source, the dependency on an open pull request, and the outside Lean developments that were not opened.

## C01 — The bullet of 5.2 "`reducedLaw ν` has mean `m` and no mass at `0`" holds only for `q < 1`

`reducedLaw ν` is defined for every offspring law (README 5.2, line 479; `Suggested.lean`, `reducedLaw`), and the hypothesis `q < 1` is attached to `map_reducedTree` only, so a reader takes the bullet (line 485) as a fact about the definition. For `ν = ½ δ_0 + ½ δ_1` one has `m = 1/2` and `q = 1`, so `thin_0 ν = δ_0`, and conditioning on `{k ≥ 1}` gives the zero measure (the Conventions' conditioning on a null event): its mean is `0`, not `1/2`, and it is not a probability measure. For `q < 1` the bullet is right, `m = ∞` included: the mean is `(1 − q) m / (1 − q)`.

The smallest change: "If `q < 1`, `reducedLaw ν` is a probability measure with mean `m` and no mass at `0`; if `q = 1` it is the zero measure."

## N01 — The supplier contract for `bgwLaw_isFinite` and the *Needs:* lines disagree on two sections

The contract (line 714) lists §§2.3, 3.2–3.5, 4.2, 5.1 as users of `GW_ν(T finite) = q`. The *Needs:* line of 5.2 cites BienaymeGaltonWatsonTrees §3.3 and 5.2 is not in that list; 3.3 is in the list and its *Needs:* line does not cite §3.3 (it uses it only through 2.3). One of the two would be aligned with the other.

## N02 — Three proofs stand in the file of target signatures

`offspringMean_thinLaw`, `pgf_thinLaw` and `percolationProb_eq_bondField` (with a private helper) are proved in `Suggested.lean`, about 120 lines. The README says so, and the supplier BranchingNumberAndTreePercolation does the same with the words "to be moved to the library with the definitions"; the same sentence here would tell a reader where the proofs are meant to end up.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 mean of `thin_p ν` | `ν=(¼,¼,½)`, `p=9/10`; `p=0`; `m=∞` | masses `.28,.315,.405`; mean `1.125=(9/10)(5/4)`; `0·∞=0` in `ofReal p * m` | agrees | none |
| 1.2 pgf of thinned law | same `ν`, `p=9/10`; `p=0` | `7/25+63s/200+81s²/200 = f(1/10+9s/10)`; constant `1` | agrees | none |
| 2.1 one bond field | one-vertex tree; ray at `p=1` | both sides `0`; both sides `1` (`setBer(u,1)=δ_u`) | agrees; proof elaborates | none |
| 2.2 cluster tree law | `p=1`; `ν=δ_b`; relabelling example | cluster tree `=T`, `thin_1 ν=ν`; `Bin(b,p)`; degrees `2,0,1,1,0` at `[],[1],[2],[2,1],[2,1,1]` | agrees | none |
| 2.3 annealed `θ` | `ν=(¼,¼,½)`, `p=9/10`, `4/5`, `1` | roots of `81s²−137s+56`: `56/81, 1`, so `25/81`; `(8/25,9/25,8/25)` mean `1`, `q=1`; `1−q` | agrees | none |
| 3.1 recursion | binary tree `p=2/3`; one-vertex; ray `p=1` | `4s²−5s+1=0` gives `¼`, `θ=¾=1−(½)²`; `1−1=0`; `1−0=1` | agrees | none |
| 3.2 inherited zero–one law | `δ_1`; `ν{0}+ν{1}=1`, `ν{1}<1`; `A=∅` | `a∈{0,1}`, `q=0`; `m<1`, `q=1≤a`; `0∉{½,1}` (control) | agrees; LP Prop. 5.6 p. 137 | none |
| 3.3 `θ=0` for `p m≤1` | `δ_1,p=1`; `δ_0`; `m=∞`; `m>1` | ray `θ=1` (control); `θ≡0`; only `p=0`; `k p(1−p)^(k−1)=1` iff `k=1,p=1` | agrees | none |
| 3.4 `p_c=1/m` on survival | `δ_1`; `δ_0`; `m=∞`; `ν=(¼,¼,½)` | `p_c=1=1/1`; survival null; `p_c=0=∞⁻¹`; `4/5`, survival `½` | agrees; LP Prop. 5.9 p. 141 (`m>1`) | none |
| 3.5 `θ(p_c)=0` | finite tree; `m=∞`; ray | `p_c=1`, `θ≡0`; `p_c=0`, `θ(0)=0`; `θ(1)=1` (control) | agrees | none |
| 3.6 `br T=m` | `δ_1`; `m=∞`; finite tree | `br=1`; `p_c=0` gives `br=∞`; `br=0` excluded by survival | agrees; LP Cor. 5.10 p. 141 | none |
| 4.1 limsup bound | `δ_0`; `δ_2`; `m<1`; `n=0` | `0^(1/n)=0≤0`; `2`; limsup `0≤m`; exponent `0⁻¹=0` harmless | agrees | none |
| 4.2 growth on survival | `δ_1`; `m=∞`; finite tree | `1→1`; `br=∞≤gr`; `0` eventually (control) | agrees; LP Ex. 5.4 p. 139 | none |
| 5.1 joint pgf of `L−L*, L*` | `ν=(¼,¼,½)`, `q=½`; `q=1`; finite `T` | `f(½)=½`; `L*∼(½,⅜,⅛)`; `f(s)`; `L*=0`, `ℕ`-subtraction safe (`L*≤L`) | agrees; LP 5.28(iii) p. 156 | none |
| 5.2 reduced tree | same `ν`; `ν{0}=0`; `q=1` | `(¾,¼)`, `f*=3s/4+s²/4`, mean `5/4`; `reducedLaw ν=ν`; zero measure, mean `0≠m` | theorem agrees; bullet needs `q<1` | C01 |
| 5.3 `d`-ary subtrees | `Bin(3,9/10)`, `d=2`; `δ_2`, `d=2,3`; `d=0,1` | `g(2/27)=16/216`, `g(7/27)=7/27`, `g(0)=7/250`; `0`; `g≡1`; `g≡0`; `g=f`, `q` | agrees; LP Thm 5.29 p. 158 | none |
| copied definitions | 2 of BienaymeGaltonWatsonTrees, 8 of BranchingNumberAndTreePercolation | compared with the owners' `Suggested.lean` on main and at the open head: identical bodies | agrees | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1, 3.1, 3.3 | BranchingNumberAndTreePercolation §3.1 | yes (open head) | yes | definitions, monotonicity `percolationProb_mono`, `θ≡0` on finite trees |
| 2.2 | BienaymeGaltonWatsonTrees §3.1, §3.2 | yes (main) | yes | `bgwLaw`; `isBGW_bgwLaw_iff` for probability measures |
| 2.3 | BienaymeGaltonWatsonTrees §3.3 | yes | yes | `bgwLaw_isFinite` |
| 3.2 | BienaymeGaltonWatsonTrees §3.2, §3.3 | yes | yes | branching property, uniqueness, `GW(finite)=q` |
| 3.4 | BienaymeGaltonWatsonTrees §3.2, §3.3 | yes | yes | ray for `δ_1`; finiteness |
| 3.4 | BranchingNumberAndTreePercolation §3.1, §3.2, §3.4 | yes | yes | monotonicity; cutset bound `ofReal_percolationProb_le_cutset`; `criticalProb` |
| 3.5 | BienaymeGaltonWatsonTrees §3.3; BranchingNumberAndTreePercolation §3.1, §3.4 | yes | yes | |
| 3.6 | BranchingNumberAndTreePercolation §2.1, §3.4 | yes | yes | `criticalProb_eq_inv_branchingNumber` assumes `T` infinite, as used |
| 4.1 | BienaymeGaltonWatsonTrees §3.3 | yes | yes | `isGaltonWatson_generationSize`; `IsGaltonWatson` there and at the pin have the same body |
| 4.2 | BienaymeGaltonWatsonTrees §3.3; BranchingNumberAndTreePercolation §2.2 | yes | yes | `branchingNumber_le_lowerGrowth`, every tree |
| 5.1 | BienaymeGaltonWatsonTrees §3.2, §3.3 | yes | yes | |
| 5.2 | BienaymeGaltonWatsonTrees §3.1, §3.2, §3.3 | yes | yes | |
| 5.3 | BienaymeGaltonWatsonTrees §3.1, §3.2 | yes | yes | |

- Source locators checked against the text: 15 of 15 (LP Prop. 5.6 p. 137, LyonsPeres line 7295; Ex. 5.4 p. 139, line 7379; Prop. 5.9, (5.7), Cor. 5.10 and the Hawkes remark p. 141, lines 7479–7516; Prop. 5.28 p. 156, line 8209, proof p. 157; Remark, Thm 5.29, (5.27) p. 158, lines 8266–8310; proof ends p. 159).
- Library declarations opened at the pin: 14 of Tau Ceti (`LocallyFiniteTree`, `prune`, `child`, `rootDegree`, `generationSize`, `IsFinite` in `TauCeti/Combinatorics/Tree/LocallyFinite.lean`; `offspringMean`, `extinctionProb`, `isLeast_extinctionProb`, `extinctionProb_eq_one_iff`, `extinctionProb_dirac_one`, `IsGaltonWatson.lintegral_eq_pow`, `pgf_lt_self_of_add_lt_one`, `pgf_binomial`, `cdf_map_cast_binomial_le_of_le_prob`, `map_preimage_setBernoulli`) and 13 of Mathlib named in the contracts; all exist in the files named.
- Cross-roadmap citations resolved: 26 *Needs:* citations (table above), plus BranchingProcessesAndRandomGraphs §1.3 and §5.1, KestenStigumAndCriticalBranching §3.1 and the three quoted scope sentences, all found as quoted.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 36 roadmaps, 137 edges, 0 problem(s)`.
- Elaboration: the one-tactic probe (each `sorry` replaced by `simp` on a copy) left all 13 targets open and produced no other error; the three proofs elaborate. The 37 elaborated signatures were compared with the README statements: no binder lost, same generality.
- Headline theorems (2.2, 2.3, 3.2, 3.4, 3.5, 3.6, 4.2, 5.2, 5.3): all stated in `Suggested.lean`; none declared not statable.
- Downstream use: `p_c(T) = 1/m` a.s. on survival (README Summary), 5 clauses: BGW law → BienaymeGaltonWatsonTrees §3.1; survival event → pinned `IsFinite`; `θ_T`, `p_c` → BranchingNumberAndTreePercolation §§3.1, 3.4; `m` → pinned `offspringMean`; a.s. for all `p` at once → 3.3, 3.4.
- Downstream use: `br T = m` a.s. on survival (named as missing in BranchingNumberAndTreePercolation, Not treated), 3 clauses: `br` → BranchingNumberAndTreePercolation §2.1; `p_c = 1/br` on infinite trees → its §3.4; `p_c = 1/m` → 3.4.
- Downstream use: the cluster of a BGW tree is BGW with law `thin_p ν`, 4 clauses: joint law → `bgwLaw` × `bondField` (2.1); relabelled cluster → `clusterTree` (2.2); thinned law → `thinLaw` (1.1); identification → uniqueness of BienaymeGaltonWatsonTrees §3.2.

Overlap check: read BranchingNumberAndTreePercolation, BranchingProcessesAndRandomGraphs, BienaymeGaltonWatsonTrees, KestenStigumAndCriticalBranching, TransienceOfInfiniteNetworksAndTrees; nothing shared (each lists percolation on Galton–Watson trees, or `br T = m`, among what it leaves out; searches for the thinned law, inherited properties, reduced trees and `d`-ary subtrees in the roadmaps on main, the open pull requests and the pinned libraries found no other owner).

Source independence: 8 passages compared with 1 source (the definition of inherited, the routes of 3.2, 3.4, 3.6, 5.1, 5.2, 5.3 and the docstring of 5.3), none shared beyond what the mathematics forces; largest share LyonsPeres, 15 of 15 locators; contents compared with LyonsPeres Chapter 5: independent (Layers 1–2 draw on §5.2, Layer 3 on §§5.1–5.2, Layer 4 on §5.1 after Layer 3 because 4.2 needs 3.6, Layer 5 on §5.7).

Research link: Layers 2–3 are Lyons (1990), `p_c = 1/m` and `br T = m` for Galton–Watson trees; 5.3 is Pakes–Dekking (1991); both as given in Lyons–Peres (2016), Propositions 5.6, 5.9, Corollary 5.10, Proposition 5.28, Theorem 5.29. Rests on the README and on the text of the book.

## Not verifiable

- The descriptions of the outside Lean developments under "Prior formalization" (formal-papers-2021, perclib, PaperLib, atlas-lean, lean-fractal-geometry): the repositories were not opened.
- Lyons (1990), Hawkes (1981) and Pakes–Dekking (1991): cited through Lyons–Peres only; the originals were not read.

## Source issues

- none

## For the human reviewers

- Scope and sources: every locator of the README (15 of 15) points into one book, Lyons–Peres, Chapter 5, read on an author's page (version of 19 August 2026); the three articles in References are cited through it.
- Merge order: the roadmap copies eight definitions from, and cites §§2.1, 2.2, 3.1, 3.2, 3.4 of, BranchingNumberAndTreePercolation, which is still an open pull request (#6478, same author); this one cannot merge first.
- Licence, not tested: README "Prior formalization" credits outside Lean repositories for results that 1.1, 1.2 (proved in `Suggested.lean`) and 5.1–5.2 overlap; those repositories were not opened, so no comparison of the Lean text with them was made.
