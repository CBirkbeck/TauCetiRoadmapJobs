# Review of MonteCarloMultilevelAndSDESchemes (pull request #3236 at 194c313)

**Verdict:** accepted

**Summary.** Accepted: the only change since the last review is a sentence in the reference entry for [G] saying that pages and theorem numbers are the printed article's, and what it says of the author's preprint (paged from 1, the complexity theorem labelled Theorem 1) agrees with the copy read. No finding, no small correction and no format note. The page of the two step-size examples in §2.4 is left as a question, since the printed page breaks could not be read; for the human reviewers, as before, wording and arrangement could not be compared with four of the six sources.

## Questions for the author

- In the Sources paragraph of §2.4 (line 243) the examples with 4⁻ˡ h₀ and 2⁻ˡ h₀ are cited "on p. 287". In the author's preprint they are the first lines of its page 30 (G lines 1384–1387), which with the offset 258 of the new reference note is p. 288; the bound on `V l` just before them closes page 29 (G lines 1378–1383). Does the printed article break the page later, so that the examples are on p. 287? I could not read the publisher's version; if it breaks as the preprint does, the page is 288.

## Previous findings

- C01 — not repaired: "as its examples with 4⁻ˡ h₀ and 2⁻ˡ h₀ on p. 287 show" (line 243), unchanged. The new note says the pages are the printed article's, which I could not read, so the point is not raised again; it is the question above.

(The previous report had no finding R01; its question on the label "Theorem 2.1" is answered by the new sentence in the references.)

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| References, [G] note: "preprint is paged from 1 and labels Theorem 2.1 as Theorem 1" | the copy on the author's page | first page numbered 1 (G line 4); "Theorem 1" at G line 259, on its page 6 = printed 264 with offset 258 | true of the preprint; printed label not read | none |
| §2.3 locator [G, Theorem 2.1, pp. 264–265] (the statement the note is about) | preprint pages 6–7 | statement G lines 259–298 on pages 6–7; proof sketch G lines 302–309 on page 7 = p. 265 | consistent with the note | none |
| §2.3 `exists_multilevel_sampleBudget`, with the allocation of the first Check | (1,2,1), (1,1,2), also (1,1,1); ε = 10⁻², 10⁻³ | L = 8, 11 each; MSE/ε² = 0.652, 0.738; cost/rate = 21.3, 22.6; 54.5, 46.3; 7.64, 6.04 | true; first two within the Check's 19–61 | none |
| §2.4 Sources, "p. 287" for the examples | preprint pages 29–30 | bound on `V l` at G lines 1378–1383 (page 29 = 287); examples at G lines 1386–1387 (page 30 = 288) | printed break not readable | question |

The rows of the previous review, of `4b8a625`, stand for every untouched statement; the diff changes no statement and no Lean file.

- Source locators checked against the text: 3 in [G] (Theorem 1 at G line 259; the proof sketch, G lines 302–309; §5.1, G lines 1339–1390).
- Library declarations opened: none; the change names no library declaration.
- Cross-roadmap citations resolved: none added or changed; the citation and overlap listings report nothing missing, no dropped id and no other open pull request changing this folder.
- Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`. No change outside the folder.
- Elaboration of `Suggested.lean`: exit 0, 22 `sorry` warnings, no other warning or error; the file is unchanged, so the one-tactic probe and the signature comparison of the earlier reviews stand.
- Description read against the head: counts (22 theorems, 12 owned definitions), pins, imports and suppliers agree; the change alters nothing the title or description states.

Overlap check: read ImportanceSamplingAndVarianceReduction, QuasiMonteCarloSparseGridsAndTractability, StochasticCalculus; the variance of the crude estimate is owned by ImportanceSamplingAndVarianceReduction §1.2 and cited here as its case of equal target and proposal; Euler–Maruyama and the solution notion are StochasticCalculus's (§§9.1, 9.6) and cited; QuasiMonteCarloSparseGridsAndTractability leaves crude and multilevel estimators to this roadmap; nothing else shared. The change adds no object.

Source independence: changed passages only; 1 passage compared with 1 source ([G]), none shared (a bibliographic note); largest share KP, 24 of 66 locators; contents not compared again, the change adds, removes or reorders no layer, and KP's text and section list could not be read.

Research link: Layer 2 is the complexity theorem of Giles (2008, 2015), in the form of Cliffe–Giles–Scheichl–Teckentrup (2011), with the allocation and the Lipschitz-payoff parameters; Layers 3–4 are the Itô–Taylor calculus and Milstein order of Kloeden–Platen (1992), which Giles's Milstein multilevel method uses (G lines 294–296, 1728); rests on the README and [G].

## Not verifiable

- [G] the printed article's theorem label and page breaks: only the author's preprint (labelled "Theorem 1", paged from 1) could be read, so "Theorem 2.1" and the page of the §5.1 examples rest on the README's new note.
- [KP] Kloeden–Platen (Springer 1992): no legal copy; all 24 locators unchecked, except that Theorem 10.3.5 is the Milstein strong-order theorem (G line 1728).
- [LPS] Lord–Powell–Shardlow (CUP 2014): no legal copy; all 16 locators unchecked.
- [AG] Asmussen–Glynn (Springer 2007): no legal copy; all 7 locators unchecked.
- [DKS] Dick–Kuo–Sloan, Acta Numerica 2013: not read; Theorem 2.1, p. 138 unchecked.
- The simulation Checks (§§1.3, 3.1, 4.1, 4.2, 4.3, 5.2) were not rerun.

Automatic checks set aside as false positives: the rule that a section comment in the Lean file must have a declaration under it flags the last section, which holds the `#check` pins of library declarations and is meant to hold nothing else.

## Source issues

- **Misprint** in G at §5.1, p. 287: the source says the step on level ℓ is h₀ times M to the power ℓ; it should be h₀ times M to the power −ℓ, as its own examples 4^(−ℓ) h₀ and 2^(−ℓ) h₀ just after show; affects nothing.

## For the human reviewers

- Not tested: Kloeden–Platen has the largest share of the locators (24 of 66) and its text and section list could not be read. The README's own locators pair §3.1, §3.2, §3.3 with KP §5.2, §§5.3–5.4, §5.5; §3.3 needs both others.
- Not tested: wording was not compared with Lord–Powell–Shardlow (16 locators), Asmussen–Glynn (7) or Dick–Kuo–Sloan (2).
- Licence: `Suggested.lean` shares five declaration names with github.com/bjbraams/lean-NASC at 8efdbf7 (NASC/MonteCarlo.lean, NASC/StochasticEquations.lean), the pull request author's own repository, which the README's "Prior formalization" section gives as Apache-2.0.
- Scope: numerical analysis of stochastic differential equations and Monte Carlo; the sources are refereed surveys and monographs. Six Checks report numerical experiments whose code is not in the folder.
