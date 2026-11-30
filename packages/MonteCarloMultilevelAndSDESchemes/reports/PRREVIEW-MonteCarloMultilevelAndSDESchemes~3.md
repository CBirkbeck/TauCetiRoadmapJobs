# Review of MonteCarloMultilevelAndSDESchemes (pull request #3236 at 4b8a625)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review, the false negative control of §3.3, is repaired, and the repaired Check and the now explicit allocation of §2.3 both recompute to the values the text gives. One small correction remains (a page number in §2.4, carried over) and no format note; none blocks. For the human reviewers, as before: wording and arrangement could not be compared with four of the six sources, Kloeden–Platen (the largest share of locators) among them.

## C01 — The examples with 4⁻ˡ h₀ and 2⁻ˡ h₀ in [G, §5.1] are on p. 288, not p. 287

In the Sources paragraph of §2.4 (line 243) the text still reads "as its examples with 4⁻ˡ h₀ and 2⁻ˡ h₀ on p. 287 show". In the copy on the author's page §5.1 opens on its page 29 and the two examples are the first lines of its page 30 (G lines 1384–1387); the article begins on p. 259, so these are pp. 287 and 288. The other two uses of "p. 287" (the section and the bound `V l ≤ 2 (…)`, G lines 1378–1383) are right. This assumes the copy's page breaks are the printed ones; I could not read the publisher's version. Change "on p. 287" to "on p. 288" in that sentence.

## Questions for the author

- [G] Theorem 2.1: the copy on the author's page labels the complexity theorem "Theorem 1" (G lines 259, 1389), on the pages you cite. Is "Theorem 2.1" the label in the printed article? I could not read the publisher's version.

## Previous findings

- R01 — repaired: "its remainder set {(0), (1), (0,1,1), (1,1,1)} already carries the whole increment f(t, X t) − f(0, X 0) in (0) and (1), so the (1,1) term is counted twice; for X = W and f(t, x) = x² the right side is 2W² − t."
- C01 — not repaired: "as its examples with 4⁻ˡ h₀ and 2⁻ˡ h₀ on p. 287 show" (line 243); written again as C01 above.
- C02 — repaired: "L the least level with 2^(−2αL) ≤ ε²/2 and N l = ⌈2 ε⁻² √(V l / C l) Σₖ √(V k C k)⌉ (the allocation that [G, p. 265] sketches …)"; the sketch is on p. 265 (G lines 302–309).
- C03 — repaired: "Layer 5 uses independent Gaussian increments and, for the exact solution in §5.1, StochasticCalculus §9.4."

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.3 first Check (allocation now stated) | (1,2,1), (½,1,1), (1,1,2); ε = 10⁻², …, 10⁻⁵ | L = 8, 11, 14, 18; 15, 21, 28, 35; 8, 11, 14, 18. MSE/ε² from 0.646 to 0.977; cost ratios 19.56 to 60.95 | true | none |
| 2.3 `exists_multilevel_sampleBudget` (cited by the Check) | same twelve cases | squared bias ≤ ε²/2, ΣV/N ≤ ε²/2 with strict total; cost within c₄ = 61 of each regime rate | true | none |
| 3.3 negative control (rewritten) | A = {v, (1,1)}, m = 1; X = W, f = x² | not hierarchical: tail (1) ∉ A. Remainder {(0),(1),(0,1,1),(1,1,1)}. Terms: 0 + (W²−t) + t + (W²−t) + 0 + 0 = 2W² − t ≠ W² | true | none |
| 3.3 `itoTaylor_expansion` (the Check's formula) | general f on the same A | I₍₀₎[L⁰f] + I₍₁₎[L¹f] = f(t,X t) − f(0,X 0) by Itô; excess is I₍₁,₁₎[f₍₁,₁₎(·,X)]; hypothesis `hA` excludes A | true | none |
| How to read the build, Layer 5 sentence | §5.1 bullet "The equation"; supplier contracts | §5.1 line 454 and contracts lines 524, 576 cite StochasticCalculus §9.4 for E u(t)² | consistent | none |

The rows of the previous review, of `5d89572`, stand for every untouched statement; the diff changes no Lean statement.

- Source locators checked against the text: 2 in [G] (the proof sketch on p. 265, G lines 302–309; the examples of §5.1, G lines 1384–1387); one is off by a page (C01).
- Library declarations opened: none new; the change touches no Lean file and no library name.
- Cross-roadmap citations resolved: 1 new sentence (StochasticCalculus §9.4, already cited in §5.1 and the supplier contracts, resolved on main in the previous review).
- Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`. No change outside the folder.
- Elaboration of `Suggested.lean`: exit 0, 22 `sorry` warnings, no other warning or error. File unchanged since `5d89572`, so the one-tactic probe and signature comparison of the previous review stand.
- Description read against the head: counts (22 theorems, 12 owned definitions), pins, imports and suppliers (§9.4 listed) agree; the change alters nothing the description states.

Overlap check: read ImportanceSamplingAndVarianceReduction, QuasiMonteCarloSparseGridsAndTractability, StochasticCalculus; the variance of the crude estimate is owned by ImportanceSamplingAndVarianceReduction §1.2 and cited here as its case of equal target and proposal; Euler–Maruyama and the solution notion are StochasticCalculus's (§§9.1, 9.6) and cited; QuasiMonteCarloSparseGridsAndTractability leaves crude and multilevel estimators to this roadmap; nothing else shared. The change adds no object.

Source independence: changed passages only; 2 passages compared with 1 source ([G]), none shared (the allocation Check is a formula, the source gives a prose sketch); largest share KP, 24 of 66 locators; contents not compared again, the change adds, removes or reorders no layer, and KP's text and section list could not be read.

Research link: Layer 2 is the complexity theorem of Giles (2008, 2015), in the form of Cliffe–Giles–Scheichl–Teckentrup (2011), with the allocation and the Lipschitz-payoff parameters; Layers 3–4 are the Itô–Taylor calculus and Milstein order of Kloeden–Platen (1992), which Giles's Milstein multilevel method uses (G lines 294–296, 1728); rests on the README and [G].

## Not verifiable

- [KP] Kloeden–Platen (Springer 1992): no legal copy; all 24 locators unchecked, except that Theorem 10.3.5 is the Milstein strong-order theorem (G line 1728).
- [LPS] Lord–Powell–Shardlow (CUP 2014): no legal copy; all 16 locators unchecked.
- [AG] Asmussen–Glynn (Springer 2007): no legal copy; all 7 locators unchecked.
- [DKS] Dick–Kuo–Sloan, Acta Numerica 2013: not read; Theorem 2.1, p. 138 unchecked.
- [G] the printed theorem label and page breaks (the author's copy reads "Theorem 1" and is paged from 1).
- The simulation Checks (§§1.3, 3.1, 4.1, 4.2, 4.3, 5.2) were not rerun.

Automatic checks set aside as false positives: the rule that a section comment in the Lean file must have a declaration under it flags the last section, which holds the ten `#check` pins of library declarations and is meant to hold nothing else.

## Source issues

- **Misprint** in G at §5.1, p. 287: the source says the step on level ℓ is h₀ times M to the power ℓ; it should be h₀ times M to the power −ℓ, as its own examples 4^(−ℓ) h₀ and 2^(−ℓ) h₀ on the next page show; affects nothing.

## For the human reviewers

- Not tested: Kloeden–Platen has the largest share of the locators (24 of 66) and its text and section list could not be read. The README's own locators pair §3.1, §3.2, §3.3 with KP §5.2, §§5.3–5.4, §5.5; §3.3 needs both others.
- Not tested: wording was not compared with Lord–Powell–Shardlow (16 locators), Asmussen–Glynn (7) or Dick–Kuo–Sloan (2).
- Licence: `Suggested.lean` shares five declaration names with github.com/bjbraams/lean-NASC at 8efdbf7 (NASC/MonteCarlo.lean, NASC/StochasticEquations.lean), the pull request author's own repository, which the README's "Prior formalization" section gives as Apache-2.0.
- Scope: numerical analysis of stochastic differential equations and Monte Carlo; the sources are refereed surveys and monographs. Six Checks report numerical experiments whose code is not in the folder.
