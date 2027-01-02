# Review of WilsonLoopErasedRandomWalk (pull request #10937 at 574d8a2)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and the repair is sound. The killed Green function of §2.1 is now the real mass at a singleton of Tau Ceti's occupation measure before the hitting time, its series form is proved in the Lean file, and the three library theorems are cited instead of being planned again; the values I recomputed on the unit triangle agree on both sides. There is one small correction (the pull request's description) and one format note (TeX, carried over), neither blocking; one point on an unrefereed source is left to the human reviewers.

## C01 — The description's list of what Tau Ceti supplies leaves out the occupation measure

The description says the work "also uses its finite mean hitting criterion, measurable lists, cylinder probabilities and Aldous–Broder theorem". Since this head, §2.1 defines the Green function through `MeasureTheory.Measure.occupationMeasure` and `Suggested.lean` imports `TauCeti.Probability.Process.Occupation.Measure`, so a reader of the description does not learn of an input the whole of Layer 2 now rests on. Adding "occupation measures" to that sentence would do. The description also still calls the Lean file "the prototype", a word the README no longer uses.

## N01 — The README still writes its mathematics in TeX

Inline `$…$` and display `$$…$$` remain throughout, including in the rewritten §2.1 (`\mathbf P_x`, `\sum_{n\ge0}`) and §4.1. The house style is Unicode, with formulas in code spans or indented code blocks.

## Previous findings

- R01 — repaired: §2.1 reads "use Tau Ceti's `MeasureTheory.Measure.occupationMeasure` before τ_S. Define `green` as its real mass at the singleton {y}"; the three theorems are cited in §2.1 and under "From Tau Ceti"; the expected-visits target is gone.
- C01 — repaired: §4.1 now has "`branch_law` (LP §4.1, Corollary 4.3, p. 101)" and "`reversible`, LP §4.1, Corollary 4.4, p. 102".
- C02 — repaired: the LP entry cites Cambridge University Press, 2016, §4.1, p. 97 and pp. 101–102 of the authors' version of 8 November 2016, and links the first author's page.
- C03 — repaired: the docstrings of `order_matters` and `input_probability` open "Sanity check"; the Check of §1.1 no longer names a theorem.
- N01 — not repaired: written again above as N01.
- N02 — repaired: no sentence of the README speaks of a prototype or of where a proof is carried out; the routes are stated as mathematics ("Induct on the reversed walk").

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.1 `green` (occupation mass at {y}) | unit triangle, S={2}, x=y=0; x=0,y=1; x∈S; y∈S | n=0: 1, n=2: 1/4, n=4: 1/16, odd n: 0; sum 4/3. G(0,1)=(1/2)(4/3)=2/3. x∈S: τ=0, mass 0. y∈S: no n<τ with X_n=y, mass 0 | agrees with Check of §2.1 (4/3) | none |
| 2.1 total mass = E_x τ_S (`occupationMeasure_univ`) | unit triangle, S={2}, x=0 | G(0,0)+G(0,1)+G(0,2)=4/3+2/3+0=2; E_0 τ = 1/(1/2) = 2 | agrees | none |
| 2.1 `green_eq_tsum` | survival event; S=∅ on the triangle | n<τ_S ⇔ ¬(τ_S≤n) ⇔ no j≤n with ω j∈S; S=∅: mass ∞, real part 0; series not summable, `tsum` 0 | proved in the file, kernel-checked; no connectedness or S≠∅ needed | none |
| 2.1 `green_summable` route | bound before `toReal` | Σ_n μ{X_n=y, n<τ} = mass at {y} ≤ total mass = mean hitting time < ∞ (connected, S nonempty), then `ENNReal.summable_toReal` | route closes with cited declarations | none |
| 2.1 geometric tail cited for the diagonal Check | a=0, B={2}, ν=δ₀ | first factor 1 (a∉B, hit at time 0), return 1/4; Σ_k (1/4)^k = 4/3 | agrees with `green` | none |
| 4.1 `branch_law`, `reversible` (locators added) | weighted triangle 0→1, 1→0 | trees 2,3,6, Z=11: 5/11 direct, 6/11 via 2; walk: (15/11)(1/3)=5/11, (15/11)(2/3)(3/5)=6/11; reverse (20/11)(1/4)=5/11 | agrees | none |

The rows for the statements this change does not touch stand as in the previous review, of `eebfa34`.

No `*Needs:*` line of a changed section cites another roadmap (§2.1 gained only `§1.2`, this roadmap's own, which defines the trajectory law and τ_S), so there is no citation table this round.

- Library declarations opened at the pin: `occupationMeasure`, `occupationMeasure_apply_singleton`, `occupationMeasure_univ`, `occupationMeasure_apply_eq_lintegral_encard` (`TauCeti/Probability/Process/Occupation/Measure.lean`); `MeasureTheory.Measure.markovChainLaw_setOf_lt_encard_before_hittingAfter` (`TauCeti/Probability/MarkovChain/KilledVisits.lean`); `ProbabilityTheory.Kernel.meanHittingTime_def` (`…/MeanHittingTime/Basic.lean`, the integral of `ENat.toENNReal` of the hitting time, the right-hand side of `occupationMeasure_univ`); `Function.hittingAfter_le_iff` (`Mathlib/Dynamics/HittingTime.lean`); `ENNReal.tsum_toReal_eq`, `ENNReal.summable_toReal` (`Mathlib/Topology/Algebra/InfiniteSum/ENNReal.lean`). All exist under the cited names.
- Elaboration of `Suggested.lean`: succeeds; `sorry` the only warning, on 8 declarations as before; `green_eq_tsum` is proved, and the statements that use `green` (`factors`, `factors_perm`, `lerw_mass`, `tree_mass`) elaborate unchanged.
- Dependency check: 158 roadmaps, 1110 edges, 0 problems. Section check: 0 findings. No new supplier gap. Nothing changed outside the folder.
- Source locators: the two added in §4.1 and the pages of the new LP entry are those the previous review read in the authors' copy (Theorem 4.1 p. 97, Corollaries 4.3 and 4.4 pp. 101–102); compared with that record, not opened again.
- Pull request text: "Eight probability targets use `sorry`" holds at this head; one omission, C01.
- Overlap check: read UniformSpanningTreesAndTransferCurrents, ElectricalNetworksAndRandomWalks, CoverTimeBoundsByEffectiveResistance; nothing shared (unchanged since the previous review; the change adds no object another roadmap states, the occupation measure being a library citation).
- Filed text: none found.
- `metadata.toml`: `core = true`, unchanged.

Source independence: changed passages only; 4 passages compared with 2 sources (L, LP), none shared; largest share LP, 4 of 7 locators in the layers (§§1.1, 3.1 and the two added in §4.1; L has 3), all into its §4.1; contents not compared again (no layer added, removed or reordered).

Research link: the headline is Wilson's theorem (Wilson 1996; Lyons–Peres 2016, Theorem 4.1) with Pemantle's branch law and Lawler's reversal (LP Corollaries 4.3, 4.4); LP §4.1 says Chapter 10 builds uniform spanning forests on Wilson's method, and Lawler's notes use the same formulas for loop measures. Rests on LP and L as read.

Scope: mainstream mathematics — probability; Wilson's theorem and the branch and reversal laws are Lyons–Peres, Probability on Trees and Networks, Cambridge University Press 2016 (copyright page read in the authors' copy); Wilson, STOC 1996 (venue as LP and Lawler cite it); no cited author is the pull request's author; builds directly on Tau Ceti's walk and tree law.

## Filed text

Filed text: none found.

## Not verifiable

- Lyons–Peres, Corollaries 4.3 and 4.4 and the page numbers of the new reference entry: not opened again this round; they are the locators the previous review read and recommended.
- Wilson, STOC 1996: the publisher's page refuses access; cited without a locator, and no statement rests on it alone.

Automatic checks set aside as false positives: the scan for choice in the body of a definition flags `branch`, which takes a path out of a unique-existence statement (`IsTree.existsUnique_path`); the value does not depend on the choice, as `branch_reverse` in the same file shows by uniqueness.

## Source issues

- none

## For the human reviewers

- The formulas of Layer 2 and the tree-mass formula of §3.2 are cited only from Lawler's 2017 lecture notes on his own page (not refereed); the headline theorems themselves are in the Cambridge University Press book.
