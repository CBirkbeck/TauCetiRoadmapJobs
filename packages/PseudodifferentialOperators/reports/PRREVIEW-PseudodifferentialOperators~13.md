# Review of PseudodifferentialOperators (pull request #6636 at b8ec068)

**Verdict:** accepted

**Summary.** An incremental re-review of 55 changed lines since `b8ec3cd`: all of them are the generated progress and status reports (`PROGRESS.md`, `STATUS.md`) brought in by merging main, and both files are byte-identical to main's; the README and `Suggested.lean` did not change, so the pull request's own change to this folder is still the two rewritten `*Needs:*` items of §7.1 and §7.3. No finding. Accepted; one small correction carried from the previous review (§7.1 also uses ComplexKahlerGeometry §5.4, which its Needs line does not name) and one format note on untouched text, neither blocking. Nothing is left for a human to decide.

## C01 — The rewritten Needs line of §7.1 names ComplexKahlerGeometry §5.7 only, while the section also consumes the weight comparison of §5.4

Carried from the previous review; the line is unchanged at this head. Now that the line cites a section instead of the whole K5a block, an implementer reads it as the complete list of what §7.1 takes from ComplexKahlerGeometry. The text of §7.1 (README lines 1608–1609) also consumes the comparison `(1+|ξ|)^(2t)≍(1+|ξ|²)^t` for every real t, which is stated in ComplexKahlerGeometry §5.4 (the compact-bundle Sobolev scale, its README line 1624), not in §5.7. Nothing is unowned, since §5.7 itself rests on §5.4; the line is only incomplete. In the Needs line of §7.1 (line 1634), "ComplexKahlerGeometry §§5.4 and 5.7 (Sobolev weight comparison; connection-Laplacian realization)" would list both.

## N01 — Untouched text: README lines 167, 1700, 1786, 2109, 2111, 2131, 2141 link other roadmaps at a fixed commit

Seven links to other roadmaps (LieGroupoidsPoisson G1.1, VonNeumannAlgebras V2, IndexTheory I2/I4 twice, NoncommutativeIntegration §§2.2–2.4, PseudoholomorphicCurveAnalysis) point at a commit hash rather than at the path on main, so a reader lands on an old text of the supplier. A relative link, or the roadmap's name and section alone, stays right. For a separate pull request.

## Previous findings

- The previous review, of `b8ec3cd`, had no finding (no R item). Its small correction C01 is not repaired: "ComplexKahlerGeometry §5.7 (connection-Laplacian realization)" (README line 1634); written again above as C01. Its format note N01 stands as N01.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §7.1 use of the weight comparison, cited through the Needs line the pull request rewrites | t = 1, ξ = 1; t = −1, ξ = 1; ξ = 0 | t = 1: (1+1)² = 4 against (1+1)¹ = 2, ratio 2; t = −1: 1/4 against 1/2, ratio 1/2; ξ = 0: 1 against 1; stated in §5.4, not §5.7 | holds; citation incomplete | C01 |
| §1.2 Peetre's theorem, which the added progress report cites (local operators on a compact base are bundle maps out of a jet bundle) | circle, P = ∂²+1; non-compact ℝ, P = Σ χ_k(x)∂^k with χ_k supported in [k, k+1] | circle: P factors through 2-jets, order 2 finite; ℝ: P is local, order k on [k, k+1], unbounded, so no single jet bundle; compactness is what bounds the order | holds as the README states it (locally finite order) | none |
| Layer 5/6 L^p scale, which the added report cites (Fredholm on W^(k,p) for 1<p<∞) | circle, D = −i∂ on W^(1,p)→L^p; endpoint p = 1 for an order-0 operator | D: kernel constants, dimension 1; range = mean-zero functions, codimension 1; index 0 for every p; p = 1: the Hilbert transform (multiplier −i·sgn k) is unbounded on L¹, so 1<p<∞ is needed | holds | none |

The rows of the previous review for the statements of §7.1 and §7.3 stand as in the previous review, of `b8ec3cd`: the README and `Suggested.lean` are unchanged since.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.1 Powers and their Sobolev domains | ComplexKahlerGeometry §5.7 | yes, on main: "5.7 Laplace-type estimates, spectral theory and the real Hodge theorem (K5a)" | yes: self-adjoint H² realization, compact resolvent, smooth eigenbasis for Laplace-type systems on a compact boundaryless base | the weight comparison used in the text is in §5.4 (C01) |
| 7.3 Elliptic complexes | ComplexKahlerGeometry §5.5 | yes, on main: "5.5 Complex-coefficient integration and de Rham cohomology (K5a)" | yes: the ℂ-valued de Rham complex and its cohomology | |
| 7.3 Elliptic complexes | ComplexKahlerGeometry §5.7 | yes, on main | yes: Hodge Laplacian, harmonic projection, Green operator | |

- Change since `b8ec3cd`: `PROGRESS.md` (+18) and `STATUS.md` (+21, −16) only; both, and `Suggested.lean`, are byte-identical to main's; against main the folder differs in 4 README lines (the two Needs items).
- Source locators checked against the text: 0 (the changed lines add or alter no source locator; none of the seeded sample falls in them).
- Cross-roadmap citations resolved: 3 of 3 again, against ComplexKahlerGeometry on main, whose folder is identical at this head (§§5.4, 5.5, 5.7 present at lines 1464, 1670, 1764).
- Record comparison with the README at the merge base: 9 layers, none removed, retitled or added; 0 headings and 0 Lean declarations changed.
- Dependency check output: `depcheck: 37 roadmaps, 133 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` at this head: `sorry` warnings only, no error, no `set_option`. The automatic checks report one matter of form (N01) and nothing else.
- Changes outside the roadmap folders the pull request owns: none at this head (the generated goal lists the previous head touched are no longer in the diff). One other open pull request (#5417) changes this roadmap and merges cleanly; no cited id is dropped anywhere.
- The pull request's text: checked against this head; "20 roadmaps" matches the 20 folders the pull request changes, and "adds no roadmap targets and introduces no new mathematical statements" and "The goal lists are generated by the main-branch sync" agree with this folder's change and with the diff outside it.
- Overlap check: read IndexTheory, ComplexKahlerGeometry, PDE; nothing shared by the change (the Laplace-type realization and the de Rham Hodge objects are owned by ComplexKahlerGeometry §5.7 and cited here).

Source independence: changed passages only; 2 passages (the two added report sections) compared with 0 sources, since they are generated summaries of library work with no source wording, none shared; arrangement not compared, since the diff adds, removes or reorders no layer.

Research link: the roadmap builds the symbol calculus, parametrices, complex powers and elliptic complexes that Atiyah–Singer (1968) use for the index theorem and Seeley (1967) for complex powers of elliptic operators; from the README's Summary and its citations in §§6–7.

## Not verifiable

- Atiyah–Singer, The index of elliptic operators I, §7, pp. 520–522 (the locator of §7.3, in untouched text beside a Needs line the pull request rewrites): only the publisher's paywalled page was found; not read.
- The sampled sections (1.2, 2.2, 3.1, 3.2, 4.1, 4.2, 5.1, 5.2, 5.5, 7.1, 7.2, 7.3, 8.1, 8.2, 9.2) are untouched since the previous review and were not read again against their sources.
- The library declarations the added progress report links describe Tau Ceti at a commit later than the pin (two of four looked for are absent at the pin); the report is generated on main and was not checked declaration by declaration.

## Source issues

- none

## For the human reviewers

- none
