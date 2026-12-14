# Review of GrowthFragmentations (pull request #5770 at 4d4e3c4)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every stated result I recomputed holds (the cumulant algebra, the comparison exponent, the sign conventions of the two temporal martingales against BBCK's index `α = −a`, the potential argument of §5.3, the triangulation roots and drift), and the sampled locators in BBCK, BCK and Shi say what the README attributes to them. There is one small correction (the branch predates its two suppliers' arrival on main, so the head does not build by itself and the description says they are still open) and three format notes, none blocking. Two points are left for a human: the reference to an external Lean repository, and the one source I could not read.

## C01 — The head does not contain the two roadmaps whose modules `Suggested.lean` imports, and the description still calls them open

A reader who checks out the head cannot build `TauCetiRoadmap/GrowthFragmentations/Suggested.lean`: lines 14–15 import the modules of PositiveSelfSimilarMarkovProcesses and BranchingRandomWalks, and neither folder is in the tree at the head, whose merge base is older than both. Both are on main now. With this folder added to main's tree as it is today, the targeted build of the module succeeds with `sorry` as the only warning in this file, so nothing in the file itself needs to change.

The description's sentence "The base alone lacks both imported modules" and its statement that the two suppliers are still open no longer describe the situation. Merging main into the branch makes the head build on its own; the description would then say that both suppliers are on main and that the build is of the head.

## N01 — Mathematics is written with `$…$` and `$$…$$` throughout the README

The house style is Unicode with ASCII in code spans, and display formulas as code spans or indented code blocks (for example line 22, `κ(q) = Ψ(q) + ∫_{y<0} (1 − e^y)^q Λ(dy)`). The 32 display delimiters and the inline ones in every section are affected; the two supplier READMEs on main are written the same way.

## N02 — `Suggested.lean` imports two other roadmaps' modules and all of Mathlib

Lines 14–15 import the `Suggested` modules of PositiveSelfSimilarMarkovProcesses and BranchingRandomWalks, and line 1 is a bare `import Mathlib`. The stated aim is Mathlib modules and individual `TauCeti.*` modules only. The carriers taken from the two roadmaps (`D`, `Absorbed`, `Regular`, `life`, `change`, `geoLaw`, `lamperti`, `psi`, `weight`, `Address`, `Family`, `Environment`, `Present`, `position`, `fieldLaw`, `m`) exist nowhere else at the pins, and BranchingRandomWalks on main imports a roadmap module in the same way.

## N03 — Sections 2.3 and 6.2 give no source locator, and one page range starts a page late

§2.3 (ranking at every time) and §6.2 (the supremum and lifetime moments) are proved by the routes given but cite nothing. Two places in a source the README already uses would serve: [BBCK, §3.1, p. 13] states that the sizes at a fixed time rank into a null sequence, and [BBCK, (12)–(13), p. 11] gives the finite moment of the exponential functional that §6.2's lifetime bound generalises. In the References, [BBCK] §2.1 begins on p. 6, not p. 7.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 ranking births (`age`, `enumerate`) | path 5→3→1→0 at times 1,2,3; label 0; tie | losses (2 at 1),(2 at 2); later first gives (age,size) (2,2),(1,2); jump at 3 is death, no label; `age w 0 = ⊤` | agrees with Check and [BBCK §2.2 p. 9] tie rule | none |
| 1.2 system law (`IsSystem`, `existsUnique_system`) | start 0; letter 0; depth-0 cylinder | `P 0` zero path so `S 0` zero system; `daughter w 0 = 0`; depth-0 marginal `P x`; depth n fixed by depth n−1 | unique, well posed | none |
| 2.2 temporal branching | dead and unborn addresses; marks on and off | `size = 0` gives `S 0`, no atoms; `pool` offsets are address lengths, ignored when unmarked | statement matches [Shi Prop 3.5], [BBCK Lemma 3.2] | none |
| 2.3 non-explosion, `ranked_sum` | finitely many live cells; unbounded family | rearrangement zero-padded (library docstring); unbounded input gives 0, excluded by cofinite limit | sound | none |
| 3.1 clocks (`scale_system`, `change_system`) | size 4, duration 2, powers 3/2 → 1/2; a = b | driver time 2/8 = 1/4; new duration 2·1/4 = 1/2; `change 0` is identity on regular paths | Check true; [BCK (20)–(21)] indices −3/2, −1/2 | none |
| 3.1 `isCell` | k = 0; block bound | `Q(ξ_n > −δn) ≤ e^{n(Ψ(q)+qδ)}`; sup bound `d·Q(sup>z) ≤ Q(ξ_1>z−C)` summable at `z = δn/2` | drift to −∞ | none |
| 3.2 finite domain (`strict_chord`) | q ≥ 2; example driver | `(1−e^y)^q ≤ min(1,y²)`; `c^r` strictly convex for `c∈(0,1)`; κ(1,2,3) = 0, −2, 0 | at most two roots; negative between | none |
| 3.3 `offspring_moment`, `excessive_power` | Ψ(q) ≥ 0; D = ∞; root | `∫e^{sΨ}ds = ∞` times `D>0`; `ofReal(·)·⊤ = ⊤`; budget `m x^q + (1−m)E X_t^q ≤ x^q`, equality at m = 1 | matches [BBCK (6)], Prop 2.2 | none |
| 4.1 coupling sign | mother 1 → 4 → 1 | loss 3, displacement `−log 3 < 0`; dividing by pre-jump size gives `−log(3/4) > 0` | Check true; BRW `m(t) = ∫e^{−tx}` gives `d^t` | none |
| 4.2 `brw_m`, `level_mean` | example driver at q = 1,2,3 | Ψ = −4,−4,−1; D = 4,2,1; m = 1, 1/2, 1; total `1/(1−m) = Ψ/κ` | matches [BBCK (10)–(11)] | none |
| 4.3 genealogical martingales | index shift; n = 0 | `preLevel 0 = x^θ`; step n+1 reads depth-n paths; BBCK's M(n) sums generation n+1 | adapted, mean `x^θ` | none |
| 5.1 `occupation_total` | x = 3, q = 2 in example; a = 0 | mother `−9/Ψ(2) = 9/4`; population `−9/κ(2) = 9/2`; [BBCK (16)] is the case x = 1 | sound | none |
| 5.2 comparison driver | tilt 2 in example; general q | up 1·4 = 4; down 8/4 + 8/4 = 4; kill 2; exponent `4·2^r+4·2^{−r}−10 = κ(2+r)`; `Ψ(q)−Ψ(θ)+D(q)−D(θ)+κ(θ) = κ(q)` | matches [BBCK Lemma 2.1(i)] | none |
| 5.3 `potential_ext` | route steps 2–4 | both added terms equal `∫∫_{r+v≤t} K_r L_v f`; `∫_0^t B = ∫_0^t C`, Lipschitz, so `B = C`; `K_t C(h)f = L_t C(h)f` | proof closes; only L needs paths | none |
| 5.4 `manyToOne`, `manyToOne_ranked` | t = 0, x = 3; upper and lower θ | unit atom at x both sides; potential moments both `−x^{q−θ}/κ(q)` at `r = q−θ−a`, r may be negative | matches [BBCK Thm 3.3, (17)] | none |
| 6.1 temporal martingales | a = 0; q < θ; q > θ with a > 0 | BBCK α = −a: upper root martingale for a ≥ 0; lower root martingale at a = 0, mean → 0 for a > 0; `P(ξ'_n ≤ 0) ≤ e^{nκ(q)}` | matches [BBCK Cor 3.5] | none |
| 6.2 two uniform bounds | r = q/a ≤ 1 and > 1 | block n bounded by `C e^{nΨ(q)}`; `(sup X^a)^r = sup X^q`; generation factor `x^q m^n`, m < 1 | finite sums | none |
| 6.3 extinction | a = 0 in example | κ(2) = −2 yet count process survives with probability 7/8 (martingale `(1/8)^N`); a > 0: `Σ_n (m/b^r)^n < ∞` | strict a > 0 needed and assumed | none |
| 6.4 `rank_contraction`, `ranked_path` | ι empty; ι = Unit, f = 1, g = 2; p = 1 | 0 ≤ 0; padded (1,0,…),(2,0,…) give 1 ≤ 1; `Σ sup^p < ∞` for p ≥ q since sups → 0 | sound | none |
| 6.5 triangulation | q = 2, 3; q = 0; drift | `z^q−1+q(1−z)+(1−z)^q = q(1−z)²`; `∫(1−z)²ν = 2∫_0^1(1+u²)du = 8/3`; κ(2)=κ(3)=0; drift `−8/3+∫(log z+1−z)ν`; finite iff q > 3/2 | matches [BCK (1), (33)] | none |

Supplier citations of the sections (all new):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | PositiveSelfSimilarMarkovProcesses §1.1 | yes | yes | absorbed family, `life`, regular paths |
| 1.1 | SkorokhodSpace §§1.4–1.5 | yes | yes | Borel evaluations, left limits, stop and shift |
| 1.1 | StableSupremumLadder §1.2 | yes | yes | jump point measure is Borel |
| 1.2 | BranchingRandomWalks §1.1 | yes | yes | addresses as finite lists |
| 1.2 | SkorokhodSpace §§1.2, 1.4 | yes | yes | Polish path space, coordinate σ-algebra |
| 2.1 | SkorokhodSpace §1.4 | yes | yes | joint measurability of evaluation |
| 2.2 | PositiveSelfSimilarMarkovProcesses §1.1 | yes | yes | restart at deterministic times |
| 2.2 | SkorokhodSpace §1.5 | yes | yes | stop, shift |
| 3.1 | PositiveSelfSimilarMarkovProcesses §§1.1–1.2, 2.2–2.3, 4.1–4.3, 6.1–6.2 | yes | yes | scaling, clock change, `geoLaw`, perpetual criterion, `lamperti`, common driver |
| 3.1 | LevyProcesses §5.1 | yes | yes | independence after a deterministic time |
| 3.3 | SkorokhodSpace §1.5 | yes | yes | stopped path |
| 3.3 | StableSupremumLadder §1.2 | yes | yes | compensation formula for nonnegative tests |
| 3.3 | PositiveSelfSimilarMarkovProcesses §§1.1, 6.2 | yes | yes | killed moment formula |
| 3.3 | LevyProcesses §1.1 | yes | yes | continuity in probability is in the definition |
| 4.1 | BranchingRandomWalks §§1.1–1.2 | yes | yes | presence, positions, product field; slot i is child i+1 |
| 4.2 | BranchingRandomWalks §§2.1–2.2 | yes | yes | Campbell, `m`, `E Σ e^{−tV} = m(t)^n` for every real t |
| 4.3 | BranchingRandomWalks §3.1 | yes | yes | `W_n` and its limit at admissible t |
| 5.1 | PositiveSelfSimilarMarkovProcesses §6.2 | yes | yes | occupation at real exponent |
| 5.2 | InfinitelyDivisibleLawsAndTriangularArrays §§2.1, 2.3, 3.2 | yes | yes | roots, convolution, compound Poisson, triplets |
| 5.2 | SkorokhodSpace §4.4 | yes | yes | unique Lévy law from time-one law |
| 5.2 | PositiveSelfSimilarMarkovProcesses §6.2 | yes | yes | killed exponent |
| 5.3 | PositiveSelfSimilarMarkovProcesses §1.1 | yes | yes | transition kernels, Chapman–Kolmogorov |
| 5.4 | PositiveSelfSimilarMarkovProcesses §§4.1, 4.3, 6.2 | yes | yes | comparison family is absorbed; occupation for r ≤ 0 |
| 6.1 | PositiveSelfSimilarMarkovProcesses §§4.2–4.3 | yes | yes | lifetime finite iff drift to −∞ |
| 6.2 | PositiveSelfSimilarMarkovProcesses §§4.1, 4.3 | yes | yes | lifetime `x^a I_a(e)` |
| 6.4 | SkorokhodSpace §§1.2, 1.4 | yes | yes | J1 space over a Polish state space |
| 6.5 | InfinitelyDivisibleLawsAndTriangularArrays §3.2 | yes | yes | triplet gives a law |
| 6.5 | SkorokhodSpace §4.4 | yes | yes | path law |
| 6.5 | SpectrallyPositiveLevyProcesses §§1.1–1.2 | yes | yes | criterion and `tripletLogLaplace`; reflected formula recomputed |

- Source locators checked against the text: 22 (BBCK 17, BCK 3, Shi 2), all at the stated number and printed page except the page range of N03.
- Library declarations opened at the pin: 24 of the names in the supplier contracts, among them `TauCeti.decreasingRearrangement` (zero padding and the zero value on unbounded input, `TauCeti/Topology/Order/DecreasingRearrangement.lean`), `TauCeti.Measure.ext_of_mgf`, `TauCeti.LevyTriplet.exponent_def`, `Measure.intensity`, `MeasureTheory.charFun_map_mul`; none missing.
- Cross-roadmap citations resolved on main: 29 rows above, plus UniformInfinitePlanarTriangulation §3.4 and SpatialPointProcessFoundations in the scope section.
- Dependency check: `depcheck: 29 roadmaps, 121 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: the head alone fails at the two roadmap imports (C01). With the folder added to main's tree the targeted build succeeds; 37 `sorry` warnings in this file, no other warning from it.
- Signatures: `#check @name` for all 87 declarations elaborated; every hypothesis is an explicit binder, none lost to a section variable; README and Lean generality agree (`isCell` and `lifetime_moment` need only a Lévy driver, as §3.1 and §6.2 say).
- Padding probe: each of the 37 theorems tried with `simp`, `rfl`, `infer_instance`; none closes.
- Downstream use: temporal many-to-one (Summary; `manyToOne_ranked`), 7 clauses: driver with negative jumps → `Driver` over Tau Ceti `IsLevyProcess`, `HasLevyTriplet`; clock power → `cells` over PositiveSelfSimilarMarkovProcesses `geoLaw`, `lamperti`; two points → `FiniteAt`, `kappa`; system → §1.2 `IsSystem`; ranked sizes → §2.1 `ranked`; comparison process → §5.2 `Shifted`, `rate`; identity → §5.4.
- Downstream use: ranked `ℓ³` path of the triangulation process (Scope, [BCK Theorem 1]), 5 clauses: driver → §6.5 `triangulation`; `a = 1/2` → `cells`; `κ(5/2) < 0` → §3.2 `strict_chord` at r = 1/2 with roots 2, 3; system → §1.2; path → §6.4 `ranked_path` with p = 3 (read, not elaborated as a separate statement).

Overlap check: read PositiveSelfSimilarMarkovProcesses, BranchingRandomWalks, StableHeightProcess, StableSupremumLadder; nothing shared (the single-cell clock, occupation and exponent stay with PositiveSelfSimilarMarkovProcesses and the generation field with BranchingRandomWalks, both imported; no roadmap on main or open owns cell systems, the temporal many-to-one formula or the rearrangement contraction, and Tau Ceti has neither `ranked_sum` nor the contraction).

Source independence: 27 passages compared with 3 sources, none shared; largest share BBCK, 17 of 22 locators; contents compared with BBCK: independent (Layer 1 ↔ first half of §2.2, Layer 2 ↔ §3.1, Layer 3 ↔ §2.1, Layer 4 ↔ rest of §2.2 and §2.3, so the order differs, and §§5.3, 6.2–6.5 have no counterpart section). [B] could not be read.

Research link: the many-to-one formula and temporal martingales are Theorem 3.3 and Corollary 3.5 of Bertoin–Budd–Curien–Kortchemski (arXiv:1605.00581), here for both roots and positive jumps; Layer 6 supplies the `ℓ³`-valued limit process of Bertoin–Curien–Kortchemski, Theorem 1 (arXiv:1507.02265). Rests on the README and both texts.

## Not verifiable

- [B] Bertoin, *Markovian growth-fragmentation processes*, Bernoulli 23 (2017): the DOI leads to Project Euclid, which gave no text. The README cites it as background with no locator, so no stated result depends on it.
- [U], the external Lean file: not opened; the README cites it only as related.

Automatic checks set aside as false positives: the build failure at the head, which comes only from the branch being older than the two supplier folders now on main (with them present the module builds; see C01).

## Source issues

- none

## For the human reviewers

- Licence: the README's [U] points to a public Lean repository (Lean-FunctionSpaces, a fixed revision) for a related rearrangement identity. I did not open it; `ranked_sum` and `rank_contraction` state different results from the one it names.
- Not tested: [B] (Bertoin 2017) could not be read; it carries no locator. The source with the largest share, BBCK, was read in its arXiv version 2, which is the version the README cites.
