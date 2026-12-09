# Review of MetastabilityAndCapacitiesOfMarkovChains (pull request #4858 at 4efbb2e)

**Verdict:** accepted

**Summary.** Accepted: no statement, Check or worked value was found false. Every theorem of Layers 1 to 4 was recomputed on the README's two networks and tested on random connected networks (loops, zero conductances, sets that meet, sets whose removal disconnects the graph) with no failure, and every locator into the two sources was read at its place. There are two small corrections, both about how the text describes Bovier–Eckhoff–Gayrard–Klein's theorems, and three format notes; none blocks. One licence question is left for the human reviewers.

## C01 — The sentence that calls 4.2 "the content of BEGK, Theorem 3.5, there stated with errors `O(ε_N)`" describes neither the source's error term nor what 4.2 delivers.

A reader takes from it that 4.2 plus Definition 4.1 give the source's estimate of the mean exit time, and that the source's error is `O(ε_N)`. Neither holds. In BEGK, (3.25), the relative error is `O(R_x |M_N| |Γ_N| / (a_N b_N) + ε_N R_x c_N)`, under the condition (3.24); the factors `|Γ_N|`, `|M_N|` and `c_N` may grow, which is why Theorem 1.3 assumes `r_N ε_N |Γ_N| |M_N| → 0` and `r_N c_N ε_N → 0`. And the source's proof does not have a uniform `δ` on the valley: in (3.29)–(3.33) the states `y` of `A(x)` are split by whether `P[τ_J < τ_x] ≤ ⅓ P[τ_y < τ_x]`, the second class being controlled by its small mass, and the other valleys take the four cases before (3.41). The two bounds of 4.2 are the inputs (3.26), (3.28) and (3.29) of that proof with the smallness left as the hypothesis `δ`; no target derives `δ` from the constants `ε`, `a`, `b` of 4.1 (the README says itself, in the Checks of 4.1, that `ε` and `a` enter no bound).

The smallest change, in 4.2 (line 414): "These are the two estimates from which BEGK derive Theorem 3.5; there the smallness of the capacity ratios is deduced from Definition 1.1 and (3.24), with relative error `O(R_x |M_N| |Γ_N| / (a_N b_N) + ε_N R_x c_N)` in (3.25). That deduction is not a target here." A matching item under "Not treated here" would make the boundary visible. The pull request description has the same phrase ("BEGK Theorem 3.5 has `O(ε_N)`") and wants the same wording.

## C02 — "Not treated here" lists BEGK, Theorem 1.3 (iii)–(iv), but part (ii) is not treated either.

Theorem 1.3 (ii) of BEGK gives, for each metastable point, an eigenvalue of `1 − P_N` itself equal to `1/E t_x (1 + o(1))`, and the location (1.12) of the rest of the spectrum. Layer 4 has only the two bounds of 4.4 on the principal Dirichlet eigenvalue `λ_B` and the bounds of 4.5 on the gap; nothing identifies eigenvalues of `1 − P`. A reader of the Scope (line 596) would conclude that (i) and (ii) are covered. Write "Theorems 1.3 (ii)–(iv) and 5.1"; with C01, part (i) is covered only in the conditional form of 4.2.

## N01 — `IsMetastableSet` is used by no statement of `Suggested.lean`.

`meanHittingTime_le_card_div` takes the two fields it needs as hypotheses, so the structure of 4.1 stands in the Lean file without a theorem that mentions it. Its docstring could say that it is kept as the definition of 4.1 and that the hitting bound is stated on its fields `b_pos` and `recurrence`.

## N02 — `Network.eq_current_of_flowEnergy_eq` is also the name of the two-vertex theorem of ElectricalNetworksAndRandomWalks 2.3.

The two roadmap namespaces keep them apart now, but the copied `Network` is "to be replaced" by that roadmap's, and then the set version and the point version share one name. A name with the sets in it (as `isLeast_flowEnergy_capacity` has) would avoid the clash.

## N03 — Two "Used in" lists of the supplier contracts name sections whose `*Needs:*` lines and routes do not use them.

ElectricalNetworksAndRandomWalks 1.2 is listed as used in 3.3, and HittingAndCoverTimes 1.3 as used in 3.1; neither route uses it and neither `*Needs:*` line lists it.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 definitions, `escapeProb_eq_sum` | triangle `A={0},B={2}`; `A={0,1}`; `x∈B∖A`; weight-0 vertex; `B=∅` | esc `2/3+1/3·3/4=11/12`, cap `3·11/12=11/4`; `2/3,3/4`, cap `5`; at `x=1∈B`: `1` vs `3/4·h<1`; `0=0` | holds; `x∉B` needed | none |
| 1.2 complement and flux | triangle; `B=∅`; one vertex without loop; edgeless 3 vertices; 8110 random pairs | `(1,1/4,0)+(0,3/4,1)=1`; flux `0=0`; `1+0=1`; `0+0≠1` | holds; connectivity needed | none |
| 2.1 capacity as energy | triangle; `A=B={0}`; 8110 random disjoint pairs | `9/16+2+3/16=11/4`; `cap({2},{0})=6·11/24=11/4`; `D=0` vs cap `3` | holds; disjointness needed | none |
| 2.2 Dirichlet's principle | triangle `f=(1,0,0)`; two-well; `A=B=∅`; 16220 random competitors | `3>11/4`; `1/(1+20+20+1)=1/42`; `0=0` with non-unique minimiser | holds | none |
| 2.3 Thomson's principle | triangle current; `θ(0,2)=1`; sets with internal edges (random) | `3/11, 8/11, 3/11`, energy `(9+32+3)/121=4/11=1/cap`; `1/2>4/11`; `E·cap=1` in 8110 cases | holds | none |
| 3.1 Green function | triangle `B={2}`; `x=y`; `B` whose removal disconnects (63870 entries, 18302 zero) | `(3,−1;−1,4)⁻¹=(4,1;1,3)/11`; column `(1,1/4)·4/11`; all entries agree | holds without BEGK's irreducibility of `Ω` | none |
| 3.2 mean hitting time formula | triangle point and set cases; two-well; `A∪B=V`; 8110 random pairs | `4/(11/4)=16/11`; `9/(11/4)=36/11`; `7/5=2/5·16/11+3/5·15/11`; `12.1·42=2541/5`; `3/3=1` | holds | none |
| 3.3 renewal bound | two-well `y=1`; `A∩B≠∅`; `A=∅`; `B=∅`; 49808 random triples | `1/42 ≤ (1/41)/1`; `0≤0`; with `B=∅`: `1` vs junk `0` | holds; `B≠∅` needed | none |
| 4.1 metastable set, hitting bound | two-well `M={0,4}`; `b=0`; `M=∅`; 1660 random `M` | esc `40/41, 20/21, 40/41`; `1/a=1/462`; `ε=1/440` (ratio an equality); times `(11/10,21/10,11/10) ≤ 63/20` | holds | N01 |
| 4.2 exit-time bounds | two-well `U={0,1}`, `W={3}`; `δ<0`; `W=∅` with `δ=−5`; 14047+14047 random | `482/41=11.756 ≤ 12.1 ≤ 2496/205=12.176`; `(1−δ)·1≤1` fails for `δ<0` | holds; `δ≥0` needed below only | C01 |
| 4.3 principal Dirichlet eigenvalue | triangle `B={2}`; `B=∅`; `B=V` | `12(1−λ)²=1`, `λ=0.71132=1−1/(2√3)`; `0`; empty set, junk `0` | holds | none |
| 4.4 eigenvalue bounds | triangle; two-well `B={1,2,3,4}`; 3709 random | `11/16=0.6875 ≤ 0.7113 ≤ 11/13=0.846`; `1/11·11=1` and `1/11·11=1` (both equalities) | holds | none |
| 4.5 Poincaré inequality and gap | triangle `f=(1,0,0)`; two-well; one vertex; 1281 random `f`, 427+1660 gap bounds | `390/169=30/13 ≤ 48/11`; gap `0.003073 ≥ 5/2541=0.001968`; `λ/π(4)=0.003224`; `0≤0` | holds | none |
| Definition 4.1 against BEGK, Definition 1.1 | read at the locator | source: (1.2) for all `z` with `≤`, (1.3) for `x≠y∈M`, `a⁻¹≤εb`; README: `z∉M`, `<`; equal since `τ_M≠τ_z` off `M` | agrees | none |
| Suppliers' conventions | ENRW `voltage`, `IsUnitFlow`, `escapeProb_eq`; HCT 1.4; MCM 2.4 | `voltage a z = g_{z}(·,a)`; `c(a)·esc=1/R=11/4`; commute `52/11=13·4/11`; `dirichletForm=D/c_G` | consistent | N02 |

- Source locators read at the text: 17 (BEGK: Definition 1.1, Corollaries 2.3 and 3.4, Lemma 2.5 with (2.14)–(2.16), Theorems 1.3, 3.1, 3.5 with (3.25)–(3.33), Lemma 4.2; Landim: (14.1), (14.2), (14.5)–(14.7), (14.11), Theorems 14.2, 14.3, the flow classes of §14.4).
- Library declarations opened at the pin: 15 (Mathlib `hittingAfter`, `mul_nonsing_inv`, `nonsing_inv_apply_not_isUnit`, `transpose_nonsing_inv`, `IsCompact.exists_isMinOn`, `lintegral_sum_measure`, `lintegral_smul_measure`, `comp_eq_sum_of_countable`, `variance`; Tau Ceti `markovChainLaw`, `markovChainLaw_eq_comp`, the Markov and strong Markov statements, `Kernel.ofPMF`, `ofPMF_apply_singleton`); all present in the files named. No capacity, equilibrium potential or metastability object in either pinned library.
- Cross-roadmap citations resolved on main: ElectricalNetworksAndRandomWalks 1.1–1.3, 2.1–2.4, 3.1, 3.2 (12 declarations, the copied definitions compared body by body), HittingAndCoverTimes 1.1, 1.3, 1.4, MarkovChainMixing 2.4; six boundary claims about neighbouring roadmaps read in their scope sections.
- The eleven outside declaration names credited in the Scope were opened at the stated commits; all exist, with the carriers the README describes.
- Dependency check: `depcheck: 48 roadmaps, 176 edges, 0 problem(s)`. The automatic checks all passed.
- `Suggested.lean` elaborates with 17 `sorry` warnings and nothing else. Elaborated types compared with the README: the ten dropped binders are instance arguments the types do not mention (`DecidableEq`, `Fintype`, the σ-algebra); no hypothesis is lost. One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp` with the definitions) closes none of the 17.
- Downstream use: exit-time estimate of 4.2, 6 clauses: walk → ENRW 1.1; `E_x τ_B` → HCT 1.1; `cap({x},B)` → 1.1; point formula → 3.2 (scratch statement elaborates, hypotheses `B≠∅`, `x∉B` only); potential bounds → 3.3; smallness of `δ` → hypothesis (C01).
- Downstream use: spectral gap bounds of 4.5, 4 clauses: `spectralGap`, `dirichletForm` → MCM 2.4; `π=c/c_G` as a measure → built in scratch as a sum of point masses; `max E_y τ_z` → HCT 1.1; `λ_B` → 4.3. Both bounds elaborate in scratch with no further hypothesis.

Overlap check: read CoverTimeBoundsByEffectiveResistance, UniformSpanningTreesAndTransferCurrents, HittingAndCoverTimes (main and its open revision), ElectricalNetworksAndRandomWalks; SpectralSparsification searched for the objects; nothing shared (resistance between sets is listed as outside the scope of the first, third and fourth).

Source independence: 12 passages compared with 2 sources, none shared; largest share BEGK, 9 of 17 locators; contents compared with BEGK (§1 introduction, §2 notation, §3 mean transition times, §4 Laplace transforms and spectra, §5, §6): independent, Layers 1–2 have no counterpart there and Layer 4 draws on §1, §3 and §4.

Research link: Layers 3–4 state the capacity estimates of Bovier, Eckhoff, Gayrard and Klein (2002) for mean metastable exit times and Dirichlet eigenvalues; Layers 1–2 are the reversible potential theory surveyed by Landim (2019, §14). Rests on the README's Summary and on both texts.

## Not verifiable

- The published numbering of the two sources (Comm. Math. Phys. 228; Probab. Surveys 16) was not opened; the README cites the arXiv v1 numbering and says so.
- The description's statement about what Tau Ceti contains after the pin was not checked; at the pin there is no `TauCeti/Combinatorics/ElectricalNetwork/`.
- The description's survey of other outside indexes of Lean libraries could not be reproduced; only the two credited repositories were opened.

## Source issues

- **Misprint** in BEGK at Theorem 1.3, printed page 5 (arXiv v1): the source says the chain is generic in the sense of Definition 2.1; it should be Definition 1.2, where genericity is defined; affects nothing.

## For the human reviewers

- Licence: the Scope credits two outside Lean developments (google-deepmind/formal-papers, joshlf/pnp). The statements here use other carriers; the path event in `eqPotential` and `escapeProb` (`Suggested.lean`, 1.1) has the form used in PaperLib's `CommuteTime.lean`, whose file carries no licence header, and in ElectricalNetworksAndRandomWalks on main.
