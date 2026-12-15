# Review of BranchingNumberAndTreePercolation (pull request #6478 at ad62d8b)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement was recomputed on the one-vertex tree, finite trees, the ray, the binary tree, the comb and the `n!` tree, the three own routes (max-flow min-cut by the decreasing recursion, the second-moment bound, Lyons's theorem from the two moment bounds) were re-derived, and all eighteen Lyons–Peres locators agree with the authors' text. There is one small correction (six results are called "not a target" although the library does not have them) and one format note, neither blocking. Left for a human: the four external Lean developments named under "Prior formalization" were not opened.

## C01 — Six results are called "not a target" although the pinned library has none of them

Sections 1.1, 1.2, 2.1, 2.2, 3.1 and 3.2 each say "This is not a target; proved in `Suggested.lean`" (README lines 69, 87, 147, 160, 260, 275). An implementer reads that as "nothing to do here", but Tau Ceti cannot import a roadmap module, and the pinned Tau Ceti has no ray, cutset, branching number or tree percolation on `TauCeti.LocallyFiniteTree` (`TauCeti/Combinatorics/Tree/LocallyFinite.lean` stops at generations, pruning and the `b`-ary trees; "cutset" occurs only in `TauCeti/Combinatorics/ElectricalNetwork/`, for finite networks). König's lemma for these trees, the level-cutting property, `br ≥ 1`, `br ≤ gr`, monotonicity of `θ_T` and the first-moment bound are therefore still library work, and 1.3, 2.3–2.6, 3.3 and 3.4 need them.

The smallest change is the wording: for example "A target whose proof is short; `Suggested.lean` proves it as `exists_isRay_iff`, and that proof can be ported", in the six places, and the same in the module docstring ("the README marks them as consequences and not targets").

## N01 — A sentence of the module docstring describes how the file was made

`Suggested.lean` line 17, "Nothing is copied from another roadmap", is a remark about the drafting, not about the statements; it would be dropped.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 rays (König) | finite tree; ray; comb | finite: no ray, `IsFinite`; ray: `r n = 1ⁿ`; comb: spine only ray | iff holds both ways | none |
| 1.2 level-cutting | ray `C={[1,1,1]}`; binary `T_n`; binary "last letter 1" | `N=3`; `N=n`; ray `[2],[2,2],…` avoids it, not a cutset | Checks true | none |
| 1.3 max-flow min-cut | finite tree; binary `c≡1`; ray `c=2^(−n)`; recursion `K_N` | finite: `∅` gives inf `0`, all flows `0`; binary: `2=2`; ray: `0=0`; `θ(y)≤K(y)≤c(y)`, strength `lim ∑K_N([j])` | true; attainment and weak duality re-derived | none |
| 2.1 `br` | `t=0`, `t=∞`; one-vertex; ray | `t=0`: sum `∞` iff `C≠∅`; `t=∞`: sum `0`; finite `br=sSup ∅=0`; ray `I(1)=1`, `I(t)≤t^(−n)→0` | `br`: `0`, `0`, `1` | none |
| 2.2 `br ≤ gr` | finite; comb; binary | `0≤0`; `1≤√2`; `2≤2` | holds | none |
| 2.3 flow form | `t=0` in `ℝ≥0`; finite; infinite | `(0^n)⁻¹=0` forces strength `0`, so `0` excluded on the flow side; finite: both sets empty; infinite: both contain `1` | suprema agree | none |
| 2.4 spherically symmetric | `b`-ary, `b=0,1,2`; 2–3 tree; `n!` tree; comb | `0,1,2`; `|T_2k|=6^k`, `|T_2k+1|=2·6^k`, `√6`; `∞=∞`; comb: `d([1])=2≠0=d([2])` | equality; flow `c/|T_n|` conserves, strength `c` | none |
| 2.5 subtrees at the root | root with one leaf; comb; binary ∨ ternary | `0=0`; `max(1,0)=1`; `max(2,3)=3`; `I_T(t)=t⁻¹∑min(1,I_(T_j)(t))` | holds | none |
| 2.6 comb | levels `m=0…8`; depth of subtree at `1ⁿ2` | `1+∑2^k=2^⌊(m+1)/2⌋`: `1,2,2,4,4,8,8,16,16`; lengths `n+1…2n+1`; `1⁷2…` reaches `15<16` | `br=1`, `gr=√2` | none |
| 3.1 `θ_T`, monotone | `p=0`; `p=1` on ray; finite tree | `setBer(u,0)=dirac ∅`, cluster `{[]}`, `θ=0`; `dirac u`, `θ=1`; `θ≡0` | Checks true | none |
| 3.2 first moment | binary `p=1/2`; ray `C={1ⁿ}` | flow `2^(−n)` has strength `1`, so every cutset sum `≥1`, `T_1` gives `1`; `pⁿ→0` | true | none |
| 3.3 second moment | binary `t=2,s=1,p=0.7`, `n=6`; negative control `t=1/10` | bound `0.4/1.4=2/7`; reach `T_6`: `0.8225`; `E X²=1.6504`, inverse `0.6059`; control: `−19/−18=19/18>1` | `2/7 ≤ 0.606 ≤ 0.822`; `E X² ≤ 1+1/(s(tp−1))` re-derived | none |
| 3.4 Lyons's theorem | ray; binary `p=2/3`; comb; finite; `n!` tree; `p=0`, `br=∞` | `p_c=1`; fixed points of `(1/3+2s/3)²`: `1/4, 1`, `θ=3/4`; `p_c=1`; finite: `ofReal 1=1≠∞=0⁻¹`; `0·∞=0<1`, `θ(0)=0`, `p_c=0` | three clauses true on infinite trees; hypothesis needed for the third only | none |
| Headline: max-flow min-cut (Lean `isGreatest_strength`) | infimum in `ℝ≥0∞` | `T_1` finite cutset, infimum finite; values off the vertices unread | README = Lean generality | none |
| Headline: `br ≤ gr`, equality, comb | as 2.2, 2.4, 2.6 | as above | README = Lean | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.2 (Check) | BranchingProcessesAndRandomGraphs §5.1 | yes, on main | yes: positive exactly when `b p > 1`, or `b = 1` and `p = 1`; so `θ = 0` at `b = 2`, `p = 1/2` | Check only, no `*Needs:*` edge |
| 3.4 (Check) | BranchingProcessesAndRandomGraphs §5.1 | yes, on main | yes: the criterion `b p > 1` for `b ≥ 2` | Check only |
| Scope | BienaymeGaltonWatsonTrees §3.1 | yes, on main | yes: defines the random tree `bgwLaw ν` | named as what an excluded result would need |

- Source locators checked against the authors' text of Lyons–Peres (version of 19 August 2026, printed page = file page − 17): 18, all correct ((1.1), Examples 1.1–1.3, Exercise 1.2, Theorem 3.1 and its proof, Exercise 3.3, the definition of `br` and (3.4), Theorem 3.5, Proposition 5.8, the standard coupling, (5.6), Corollary 5.10, Proposition 5.11, (5.11), Theorem 5.14, Theorem 5.15).
- Library declarations opened at the pins: `TauCeti.LocallyFiniteTree` and its API (`TauCeti/Combinatorics/Tree/LocallyFinite.lean`), `setBernoulli_setOf_subset`, `stochasticLE_setBernoulli` (`TauCeti/Probability/Distributions/SetBernoulli.lean`), `ProbabilityTheory.setBernoulli`, `setBernoulli_zero`, `setBernoulli_one` (Mathlib), the lattice `percolationProb`, `criticalProb`, `percolationProb_mono` (`TauCeti/Probability/Percolation/`), the `b`-ary generation count, and the five Mathlib names of the supplier contracts: all exist as described.
- Cross-roadmap citations resolved on main: 3 (table above); the three quoted Scope sentences of BienaymeGaltonWatsonTrees, BernoulliPercolation and BranchingProcessesAndRandomGraphs are there as quoted; ElectricalNetworksAndRandomWalks excludes infinite networks as stated.
- Dependency check: `depcheck: 33 roadmaps, 127 edges, 0 problem(s)`; no UPWARD or CYCLE line. Every `*Needs:*` item is a section of this roadmap or a pinned declaration. Nothing changes outside the folder.
- Elaboration: `Suggested.lean` elaborates at the pins with `sorry` as the only warning (7 declarations); no `set_option`, no sorried data, no `lemma`. The elaborated types of the 25 declarations were compared with the README statements: no binder lost, none changed.
- One-tactic probe on a copy of the file (`rfl`, `simp`, `infer_instance`) on the 7 sorried theorems: none closes. No padding found.
- Downstream use: Lyons's theorem (§3.4, the README's headline; no consumer is named), 6 clauses: locally finite tree → pinned `TauCeti.LocallyFiniteTree`; infinite → pinned `IsFinite`; `θ_T(p)` → §3.1; `br T` → §2.1; `p · br T` in `[0, ∞]` → Conventions; `p_c(T)` → §3.4. Stated in `Suggested.lean` as `criticalProb_eq_inv_branchingNumber`.
- Overlap check: read BranchingProcessesAndRandomGraphs, BienaymeGaltonWatsonTrees, BranchingRandomWalks, ElectricalNetworksAndRandomWalks, BernoulliPercolation; nothing shared (each leaves general trees out; the `b`-ary tree of BranchingProcessesAndRandomGraphs §5.1 stays there on its own carrier). No open roadmap pull request states the branching number, cutsets to infinity or percolation on a general tree.

Source independence: 9 passages compared with 1 source (Conventions on flows, routes of 1.2, 1.3, 2.2, 2.4, 2.5, 3.2, 3.3, 3.4 against Lyons–Peres §1.2, §3.1, §3.2, §5.2, §5.3), none shared; largest share Lyons–Peres, all 18 locators (Lyons 1990 is named without a locator); contents compared with Lyons–Peres: independent (Layer 1 draws on its §3.1, Layer 2 on §1.2 and §3.2, Layer 3 on §§5.2–5.3; the order 1.3 → 2.3 → 3.4 is forced by the `*Needs:*` lines, and 1.3, 2.4–2.6, 3.3 and the route of 3.4 are not the source's).

Research link: The headline is Lyons's theorem `p_c(T) = 1/br T` (Lyons 1990; Lyons–Peres 2016, Theorem 5.15), the starting point for the branching number of Galton–Watson trees (Corollary 5.10) and biased random walks on trees (Theorem 3.5); rests on the README and the Lyons–Peres text read.

## Not verifiable

- R. Lyons, *Random walks and percolation on trees*, Ann. Probab. 18 (1990): not read; the README cites it only as the origin, through Lyons–Peres, with no locator of its own.
- The four external Lean developments under "Prior formalization" (atlas-lean, perclib, formal-papers, formal-papers-2022) and the declaration names quoted from them: not opened, so the description of what each contains was not checked.

## Source issues

- none

## For the human reviewers

- **Licence.** The README (lines 386–401) names four public Lean developments on regular trees. They were not opened, so no comparison of `Suggested.lean` with them was made; the README says none defines the branching number.
- **Not tested.** Lyons (1990), named in the References as the origin of Theorem 5.15, was not read; every locator of the README is into Lyons–Peres, which was read in the authors' copy.
