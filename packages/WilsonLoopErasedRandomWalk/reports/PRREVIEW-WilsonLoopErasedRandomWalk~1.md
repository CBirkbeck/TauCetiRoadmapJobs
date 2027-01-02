# Review of WilsonLoopErasedRandomWalk (pull request #10937 at eebfa34)
**Verdict:** needs changes

**Summary.** Changes are needed on one point: the killed Green function of §2.1 is built again as a bare series although the pinned Tau Ceti already has this object, the occupation measure of a process before a random time, with the two facts §2.1 asks to be proved about it. Every statement I computed (the erasure examples, the Green products, the path and tree formulas, the weighted triangle, the degenerate one-vertex and weight-zero cases) came out as the README says, and the source locators of Lawler's notes and of Lyons–Peres hold. There are three small corrections and two format notes, none blocking; one question on a link is left to the human reviewers.

## R01 (P2) — The Green function of §2.1 restates Tau Ceti's occupation measure before a hitting time, and two of its targets are library theorems about that object

An implementer following §2.1 would build a second copy of an object the library has and prove again what is proved for it; the supplier contracts do not mention it. In `TauCeti/Probability/Process/Occupation/Measure.lean` the pinned library defines `MeasureTheory.Measure.occupationMeasure μ X τ` as the sum over `n` of the law of `X n` on `{n < τ}`. For the coordinate process under `trajectory N x` and `τ = hittingAfter · S 0`:

- `occupationMeasure_apply_singleton` gives its mass at `{y}` as `∑' n, μ {X n = y ∧ n < τ}`, which is the series of `green` term by term (`n < τ_S` says that no time `j ≤ n` is in `S`);
- `occupationMeasure_apply_eq_lintegral_encard` is "the interpretation as the expected number of visits" (§2.1, line 108);
- `occupationMeasure_univ` with `ProbabilityTheory.Kernel.meanHittingTime_def` is the step "bound the total count by `τ_S`, whose mean is finite" (line 109).

I checked the identification at the pins: in a scratch file, `green N S x y = (occupationMeasure (trajectory N x) (fun n ω => ω n) (fun ω => hittingAfter ω S 0) {y}).toReal` elaborates from `occupationMeasure_apply_singleton` and `ENNReal.tsum_toReal_eq`, given the pointwise equivalence just stated; it needs neither connectedness nor `S` nonempty. `TauCeti/Probability/MarkovChain/KilledVisits.lean` also has the visit count before hitting a set and its geometric tail, which is the diagonal value used in the Checks.

Smallest change: in §2.1 and in "From Tau Ceti", cite `MeasureTheory.Measure.occupationMeasure` with the three declarations above; define `green` as the real mass at `{y}` of that measure (or keep the series and say it is that mass by `occupationMeasure_apply_singleton`); drop the expected-visits interpretation as a target. `green_summable`, the vanishing on `S`, `G_S(x,x) ≥ 1` and everything from `factors` on stay as they are.

## C01 — The two theorems of §4.1 have no locator

§4.1 states the branch law and the reversal law without a source, so a reader cannot check their hypotheses against the literature. They are Lyons–Peres, *Probability on Trees and Networks* (Cambridge University Press, 2016), §4.1, Corollary 4.3 (p. 101) and Corollary 4.4 (p. 102), both for a finite network and arbitrary vertices `x`, `y`; I read them in the copy on the first author's page. Adding "(LP, Corollaries 4.3 and 4.4)" at the two claims would do.

## C02 — The Lyons–Peres entry cites a 2013 draft by its pages, through a copy on another person's course page

The reference gives "draft of 29 July 2013 … pp. 106–107" and links a file under another lecturer's course directory. A reader holding the book cannot use those pages: in the published version (Cambridge University Press, 2016; the authors' online copy is dated 8 November 2016) the definition of loop erasure, Wilson's method and Theorem 4.1 are on p. 97 of §4.1, and the proof by stacks follows on pp. 98–100. The section and theorem numbers agree with what the README says of them. Citing the published book with "§4.1, Theorem 4.1, p. 97", and linking the authors' own page if a link is wanted, would make the locator checkable.

## C03 — Two declarations of `Suggested.lean` ask an implementer for nothing

`input_probability` closes by unfolding and `infer_instance` (a product of Markov chain laws is a probability measure), and `order_matters` evaluates the Check of §1.1 by `rfl`. If they are kept as sanity checks of the definitions, say so in their docstrings; the Check of §1.1 already carries the computed values, and it need not name a theorem.

## N01 — The README writes its mathematics in TeX

Inline `$…$` and display `$$…$$` are used throughout (`\mathbf P_x`, `\prod_{i=1}^k`, `\frac`), which the repository's pages do not render. The house style is Unicode, with formulas in code spans or indented code blocks.

## N02 — The README narrates the Lean file

"Both results are proved in the prototype", "The prototype partitions by the first hit time…", "The proof in Suggested.lean inducts on the reversed walk" (§§1.1, 1.2, 3.1, 3.2, 4.1) describe the state of a file, not the mathematics; a proof route can be given without saying where it is already carried out.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 `eraseLoops`, last-visit rule | word 0,1,2,0,3,1,4; word 0,1,0; nodup word | scan: [0,3,1,4]; last visit of 0 at index 3, suffix 3,1,4 gives [0,3,1,4]; [0,1,0] ↦ [0]; identity on nodup | agrees; LP §4.1 p. 97 defines LE by last visits | none |
| 1.1 `chronological`, `order_matters` | same walk in K₅ | direct `bypass` [0,1,4]; reverse-bypass-reverse [0,3,1,4]; both proved in the file, kernel-checked | agrees | C03 |
| 1.2 `stopped`, `lerw`, `lerw_path` | x ∈ S; S = ∅; one vertex of weight 0 | x ∈ S: hit at 0, both lists [x], p = nil, dropLast empty; S = ∅: hitting time ⊤, list [] | agrees; hypotheses S nonempty, connected present in Lean | none |
| 2.1 `green`, `green_summable` | unit triangle S={2}; x ∈ S; y ∈ S | return to 0 before 2: (1/2)(1/2)=1/4, G=4/3; x∈S: every term 0; `n<τ_S` ⇔ ∀ j≤n, ω j ∉ S | agrees; object is the library's occupation measure | R01 |
| 2.1 `factors`, `factors_perm` | triangle [0,1]; weighted triangle S={1}, orders [0,2] and [2,0]; repeated entry; entry in S | 4/3·1=4/3 (fixed set: 16/9); 15/11·1 both orders (returns 4/15 each); repeat or entry in S: a diagonal factor 0 in every order | agrees; swap identity G_{S∪x}(y,y)=(1−h_yx h_xy)G_S(y,y) rechecked | none |
| 2.2 `lerw_mass`, `transitions` | k=0; two vertices c(0,0)=a, c(0,1)=b; weighted triangle 0→1 | k=0: 1·1 and P=1; ((a+b)/b)(b/(a+b))=1; direct 15/11·1/3=5/11, via 2: 15/11·2/3·1·3/5=6/11, sum 1 | agrees with L Props 3.1–3.4 (boundary factor 1) | none |
| 3.1 `grow`, `wilson`, `termination` | one vertex; root inside schedule; triangle r,a,b with W_a=(a,b,a,r), W_b=(b,r) | one vertex: ({r},∅), ∅ a spanning tree; root step adds [r]; a first: {ar,br}; b first: {br,ab} | agrees with Check 3.2 | none |
| 3.2 `tree_mass` | weighted triangle, roots 1 and 0; one vertex | root 1: (15/11)/15=1/11; root 0: (20/11)/20=1/11; Z=2+3+6=11; one vertex: 1·1/1=1 | agrees; L Prop 4.7 gives p(T;x₀)F(A) | none |
| 3.2 `wilson_law`, `independent_of_order`, `same_as_first_entrance` | weighted triangle | masses 2/11, 3/11, 6/11 from tree_mass equal w(T)/Z | agrees with LP Thm 4.1 | none |
| 4.1 `branch`, `branch_law`, `reversible` | weighted triangle 0→1 and 1→0; x=y; one vertex | tree side 5/11, 6/11; walk side 5/11, 6/11; reverse: G=1/(1−9/20)=20/11, 20/11·1/4=5/11; x=y: both [x] | agrees with LP Cor 4.3, 4.4 | C01 |
| Conventions | `graph`, `walk`, `ust` at the pin | `graph_adj`: x≠y ∧ 0<cond; weight 0 ⇒ `walkPMF = pure x`; `ust` Boltzmann on spanning trees with ∏ edgeCond | agrees | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope | ElectricalNetworksAndRandomWalks §1.1 | yes, main | yes: networks and their walk | no `*Needs:*` line cites a roadmap; these are the Scope paragraph's citations |
| Scope | ElectricalNetworksAndRandomWalks §3.1 | yes, main | yes: visits to `a` before `τ_z`, geometric law | |
| Scope | UniformSpanningTreesAndTransferCurrents §§1.1, 4.2 | yes, main | yes: tree law; Aldous–Broder | its scope lists Wilson's algorithm as not treated |
| Scope | FirstPassagePercolationShapeTheorem §2.2 | yes, main | yes: path extraction by `bypass` | |

- Downstream use: Wilson's theorem (`wilson_law`), 6 clauses: network, walk → Tau Ceti `ElectricalNetwork`, `walk`; connected → `N.graph.Connected`; root, schedule → `Schedule`; independent inputs → `input`; algorithm → `grow`, `wilson`; target law → Tau Ceti `ust`.
- Downstream use: branch law and reversal (`branch_law`, `reversible`), 4 clauses: tree law → `ust`; branch → `branch` (Mathlib `IsTree.existsUnique_path`); stopped erased walk → `lerw`, `trajectory`; reversal → `List.reverse`.
- Source locators checked against the text: 7 (L Props 3.1–3.4, Exercise 3, Prop 4.7, pp. 11–13 and 22; LP §4.1 definition of loop erasure, Wilson's method, Thm 4.1, p. 97; Cor 4.3, 4.4, pp. 101–102).
- Library declarations opened at the pin: the 20 Tau Ceti names and 8 Mathlib names of the supplier contracts all exist under the stated names; plus `occupationMeasure` and `KilledVisits` for R01.
- Cross-roadmap citations resolved: 4 (table above). Dependency check: 158 roadmaps, 1108 edges, 0 problems. Section check: 0 findings.
- Elaboration of `Suggested.lean`: succeeds, `sorry` the only warning (8 declarations). Padding probe by reading: `input_probability` (`infer_instance`), `order_matters` (`rfl`).
- Overlap check: read UniformSpanningTreesAndTransferCurrents, ElectricalNetworksAndRandomWalks, CoverTimeBoundsByEffectiveResistance (main), and searched the open heads (RandomWalksOnGaltonWatsonTrees, HittingAndCoverTimes among them) for loop erasure and Wilson's algorithm; nothing shared: the first two list Wilson's algorithm as outside their scope, and no open roadmap states it.
- Filed text: none found.
- Pull request text: the description agrees with the head (eight `sorry` targets, three corollaries derived from them, no open roadmap dependency). `metadata.toml` has `core = true`, right for a probability roadmap.

Source independence: 8 passages compared with 2 sources (L, LP), none shared; largest share L, 3 of 5 locators in the layers; contents compared with L (§§3, 4.1–4.5): independent, Layer 2 proves the permutation rule before the path formula and Layers 1 and 4 have no section there.

Research link: the headline is Wilson's theorem (Wilson 1996; Lyons–Peres 2016, Theorem 4.1) with Pemantle's branch law and Lawler's reversal (LP Corollaries 4.3, 4.4); LP §4.1 says Chapter 10 builds uniform spanning forests on Wilson's method, and Lawler's notes use the same formulas for loop measures. Rests on LP and L as read.

Scope: mainstream mathematics — probability; Wilson's theorem and the branch and reversal laws are Lyons–Peres, Probability on Trees and Networks, Cambridge University Press 2016 (copyright page read in the authors' copy); Wilson, STOC 1996 (venue as LP and Lawler cite it); no cited author is the pull request's author; builds directly on Tau Ceti's walk and tree law.

## Filed text

Filed text: none found.

## Not verifiable

- Wilson, STOC 1996: the publisher's page refuses access; the README cites it without a locator, and no statement rests on it alone.
- The 2013 draft of Lyons–Peres at the linked address: a copy on a third party's page, not opened; its page numbers 106–107 were not checked (C02 gives the published ones).
- The pointwise step of the identification in R01 (`n < τ_S` exactly when no time `j ≤ n` is in `S`) was used as a hypothesis in the scratch elaboration, not closed there.

Automatic checks set aside as false positives: the scan for choice in the body of a definition flags `branch`, which takes a path out of a unique-existence statement (`IsTree.existsUnique_path`); the value does not depend on the choice, as `branch_reverse` in the same file shows by uniqueness.

## Source issues

- **Misprint** in L at §3, definition of the loop erasure, p. 10: the source sets the next erased vertex with the index j+1 on η; it should be the index i+1, matching the times j_i; affects nothing.

## For the human reviewers

- Licence: the Lyons–Peres reference (README References, first entry) links a 2013 draft of the book hosted in another lecturer's course directory, not on an author's or the publisher's page.
- The formulas of Layer 2 and the tree-mass formula of §3.2 are cited only from Lawler's 2017 lecture notes on his own page (not refereed); the headline theorems themselves are in the Cambridge University Press book.
