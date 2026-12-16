# Review of PseudodifferentialOperators (pull request #6636 at b8ec3cd)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `36dba3e`. The change rewrites two `*Needs:*` items, in §7.1 and §7.3, from the label "K5a" to ComplexKahlerGeometry §5.7 and §§5.5 and 5.7; both sections exist on main and state what the two sections use, no layer, item or Lean declaration changes, and the dependency check shows no upward or cyclic edge. Accepted; one small correction (§7.1 also uses ComplexKahlerGeometry §5.4, which the rewritten line does not name) and one format note on untouched text, neither blocking. Nothing is left for a human to decide.

## C01 — The rewritten Needs line of §7.1 names ComplexKahlerGeometry §5.7 only, while the section also consumes the weight comparison of §5.4

Now that the line cites a section instead of the whole K5a block, an implementer reads it as the complete list of what §7.1 takes from ComplexKahlerGeometry. The text of §7.1 (README line 1609) also consumes the comparison `(1+|ξ|)^(2t)≍(1+|ξ|²)^t` for every real t, and that is stated in ComplexKahlerGeometry §5.4 (the compact-bundle Sobolev scale, its README line 1624), not in §5.7. Nothing is unowned, since §5.7 itself needs §5.4; the line is only incomplete. In the Needs line of §7.1 (line 1634), "ComplexKahlerGeometry §§5.4 and 5.7 (Sobolev weight comparison; connection-Laplacian realization)" would list both.

## N01 — Untouched text: README lines 167, 1700, 1786, 2109, 2111, 2131, 2141 link other roadmaps at a fixed commit

Seven links to other roadmaps (LieGroupoidsPoisson G1.1, VonNeumannAlgebras V2, IndexTheory I2/I4 twice, NoncommutativeIntegration §§2.2–2.4, PseudoholomorphicCurveAnalysis) point at a commit hash rather than at the path on main, so a reader lands on an old text of the supplier. A relative link, or the roadmap's name and section alone, stays right. For a separate pull request.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §7.1 Needs: ComplexKahlerGeometry §5.7 gives the connection-Laplacian realization | P = 1+∇*∇ on a Hermitian bundle, compact boundaryless base; circle L = 1−∂² | §5.7: formally self-adjoint nonnegative Laplace-type P ⇒ H² realization, compact resolvent, smooth eigenbasis; L has symbol ξ², P = L−1 = −∂² ≥ 0; eigenvalues 1+k² = 1, 2, 5 at k = 0, 1, 2, matching the Check | holds | none |
| §7.1 use of the weight comparison | t = 1, ξ = 1; t = −1, ξ = 1 | (1+1)² = 4 against (1+1)¹ = 2, ratio 2; t = −1: 1/4 against 1/2, ratio 1/2; bounded both ways; stated in §5.4, not §5.7 | holds; citation incomplete | C01 |
| §7.3 Needs: ComplexKahlerGeometry §§5.5 and 5.7 for the de Rham comparison | circle; flat torus ℝ²/ℤ² | §5.5: ℂ-valued de Rham complex and cohomology; §5.7: Δ = d*d+dd*, Green operator, harmonic representatives. Circle: Green multiplier 1/k² = 1, 1/4 at k = 1, 2 and 0 at k = 0 (§7.3 Check); b₁ = 1 (§5.7 Check); torus b₁ = 2 | holds | none |
| §7.3 de Rham symbol exactness (cited statement) | circle, ξ = 1 and ξ = 0 | ξ = 1: 0→ℂ→ℂ→0 with middle map i, an isomorphism, exact; ξ = 0: map 0, not exact, and not required | holds | none |
| Direction of supply between the two roadmaps | edges of §7.1, §7.3 and of ComplexKahlerGeometry §5.7 | §5.7 needs PseudodifferentialOperators P1.0 only; §§7.1, 7.3 need §5.7; P1.0 needs K5a's initial density bundle (§5.1) only: no section-level cycle; the same edges as on main | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.1 Powers and their Sobolev domains | ComplexKahlerGeometry §5.7 | yes, on main: "5.7 Laplace-type estimates, spectral theory and the real Hodge theorem (K5a)" | yes: H² self-adjoint realization, compact resolvent, complete smooth eigenbasis, Green inverse for every formally self-adjoint nonnegative Laplace-type system on a compact boundaryless base; it names P7 as a consumer | the weight comparison used in the text is in §5.4 (C01) |
| 7.3 Elliptic complexes | ComplexKahlerGeometry §5.5 | yes, on main: "5.5 Complex-coefficient integration and de Rham cohomology (K5a)" | yes: the ℂ-valued de Rham complex and its cohomology on the shared form carrier | |
| 7.3 Elliptic complexes | ComplexKahlerGeometry §5.7 | yes, on main | yes: Hodge Laplacian Δ_d, harmonic projection, Green operator, the de Rham Hodge theorem on compact Riemannian manifolds | |

- Source locators checked against the text: 0 (the change adds or alters no source locator; see Not verifiable for the one sampled locator next to a changed line).
- Cross-roadmap citations resolved: 3 of 3, against ComplexKahlerGeometry on main (sections 5.4, 5.5 and 5.7 read in full for what is used).
- Record comparison with the README at the merge base: 9 layers, none removed, retitled or added; 0 headings and 0 Lean declarations changed; `Suggested.lean` is byte-identical to main's.
- Dependency check output: `depcheck: 36 roadmaps, 133 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: the targeted build of the `Suggested.lean` module passed in the worker's run; it was not re-run here since the file is unchanged. No library declaration is added or altered by the change, so none was opened at the pin.
- Overlaps: one other open pull request (#5417) changes this roadmap and merges cleanly with this head; no cited id is dropped by an open pull request, and this pull request drops none.
- The pull request's text: its sentences about this kind of change ("current section identifiers", "adds no roadmap targets and introduces no new mathematical statements") agree with the 4 changed lines of this folder.
- Overlap check: read IndexTheory, ComplexKahlerGeometry, PDE; nothing shared by the change (the Laplace-type realization and the de Rham Hodge objects are owned by ComplexKahlerGeometry §5.7 and cited here; elliptic complexes of general order stay with §7.3).

Source independence: changed passages only; 2 passages compared with 0 sources (the changed lines are supplier citations with no source wording), none shared; arrangement not compared, since the diff adds, removes or reorders no layer.

Research link: the roadmap builds the symbol calculus, parametrices, complex powers and elliptic complexes that Atiyah–Singer (1968) use for the index theorem and Seeley (1967) for complex powers of elliptic operators; from the README's Summary and its citations in §§6–7.

## Not verifiable

- Atiyah–Singer, The index of elliptic operators I, §7, pp. 520–522 (the sampled locator of §7.3, in untouched text beside the changed Needs line): the only copy found is the publisher's paywalled page; no legal open copy, so the locator was not read.
- The other sampled sections (2.1, 3.1, 3.2, 4.1, 4.2, 5.2, 5.3, 5.5, 6.1, 6.2, 8.1, 8.2, 9.1, 9.2) are untouched and unaffected by the change; they were not re-read against their sources in this review of the change.

Automatic checks set aside as false positives: the report of files changed outside the roadmap folders lists three generated item lists under `goals/`, which are regenerated from the roadmaps the pull request changes and are not hand edits to another roadmap.

## Source issues

- none

## For the human reviewers

- none
