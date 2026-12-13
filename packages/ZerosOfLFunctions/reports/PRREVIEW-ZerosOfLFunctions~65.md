# Review of ZerosOfLFunctions (pull request #3027 at f9436a3)

**Verdict:** accepted

**Summary.** An incremental re-review of the 51 lines changed since `61d121e`: the branch merged `main`, which divides Layer 9 into §§9.1–9.4, and the section this pull request adds there is now §9.5, with every citation of it following. No statement of this pull request changed and there is no finding; the previous small correction is repaired. One format note, not blocking. Nothing new is left for a human to decide.

## N01 — §9.5 still refers to "the hypothesis *GRH* and the `ζ` bridge above", which now has a number.

Since Layer 9 is divided, the definition of *GRH* and its agreement with `RiemannHypothesis` are §9.3; the `*Needs:*` line of §9.5 (README line 2888) and its route could say "§9.3" where they say "above", as the layer's Dependencies paragraph already does for the other sections. The reference is unambiguous as it stands.

## Questions for the author

- 8.5a and the References cite Ingham by chapter only ("Ingham, Chapter IV"). Is the statement Theorem 30 of that chapter, and on which page? I found no legal copy to give the locator myself. (Carried from the previous two reviews; the text is unchanged.)

## Previous findings

- C01 — repaired: the head has `main`'s `### 9.1 Certificates of zeros in rectangles` … `### 9.4 The bridge to the contour integral`, and this pull request's section is `### 9.5 Primitive Dirichlet characters: the completed and the uncompleted hypothesis`; the description says "§9.5".
- The previous report had no finding (R) to carry.

## Verified sound

| Statement | Instances tried | Values computed (README side / my side) | Result |
| --- | --- | --- | --- |
| 9.4, the bridge (text of `main`, new in this branch: "the germ-level boundary condition alone suffices as well") | `f(z) = z − 1/2` on `[0,1] × [−1,1]`, with the value at the boundary point `0` changed to `0` | README: integral `= 2πi·zeroCount`; mine: order at `0` still `0`, integrand changed at one parameter value, integral `2πi·1`, `zeroCount = 1` | holds; the pinned theorem assumes only order `0` on the frontier |
| 9.5, Check on `χ₋₄` (renumbered, text unchanged) | `χ₋₄`, parity `1`, `s = 0` | README: `Λ_χ(0) = 1/2`; mine: `Gammaℝ(1) = π^{−1/2}Γ(1/2) = 1`, `L(0, χ₋₄) = 1/2`, product `1/2 ≠ 0` | agrees |
| 9.5, "the `ζ` bridge above" after the renumbering | `q = 1`: divisor of `completedRiemannZeta` at `1` and at `−2` | 9.3 (above 9.5): `−1` and `0`; mine: simple pole at `1`, zero of `ζ` at `−2` cancelled by the pole of `Gammaℝ` | the reference still resolves, to 9.3 |

The rows of the previous reviews, of `61d121e` and before, stand for every untouched statement.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 9.3 | LFunctions Layers 3 and 5 (the two families) | yes | yes | Dedekind zeta in Layer 3, finite-order Hecke L-functions in Layer 5; the line is `main`'s |

- Source locators checked against the text: 0; the changed passages carry none (section headings, `*Needs:*` and `*In Tau Ceti:*` lines of `main`, and the number 9.5 in six places). Of the seeded sample, 9.5 falls in the change by its number only.
- Tau Ceti declarations opened at the pin: `TauCeti.Contour.argumentPrinciple_rectBoundary_zeroCount` (`Analysis/Contour/Argument/Rectangle/Divisor.lean`: hypotheses are meromorphy on a set containing the rectangle, order `0` on its frontier, nonnegative divisor); the eleven other names on the new `*In Tau Ceti:*` lines located in `Analysis/Meromorphic/Counting/Certificate.lean`, `NumberTheory/LFunctions/Zeros/CriticalLine.lean` and `NumberTheory/LFunctions/Zeros/Completion/GeneralizedRiemannHypothesis.lean`.
- Cross-roadmap citations resolved: the nine citations of this roadmap's §9.5 in RiemannHypothesisStatementsAndConsequences (line 683) and ConsequencesOfTheRiemannHypothesisForDirichletLFunctions (lines 242, 245, 254, 258, 262, 541, 1920, 1958) all read §9.5; no "§9.1" of this roadmap is left that means the Dirichlet section. Inside the README the three remaining "9.1" are the heading and the `*Needs:*` lines of 9.2 and 9.4, which mean the certificates.
- Record: Layer 9 at this head is `main`'s §§9.1–9.4 word for word (compared with the README at the merge base `571d722`), followed by §9.5; against the merge base the folder differs in `README.md` and `Suggested.lean` only, 0 headings removed, 5 added, 10 layers kept.
- Automatic checks: all passed. Dependency check: `depcheck: 35 roadmaps, 146 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean`: 25 `sorry` warnings and nothing else. The one changed line is the number in the module docstring; no declaration changed, so the signatures stand as the earlier sweep printed them.
- The pull request's text: the description reads "ZerosOfLFunctions gains §8.4a … §8.5a … §8.6a … §8.7a … and §9.5 …; these three lose or renumber no section and gain no supplier", and names the two declarations of §8.6a; both agree with this head. The pull request changes no file outside `TauCetiRoadmap/`. The other open pull request that changes this README (the one marking core roadmaps) merges cleanly with this head.
- Overlap check: read RiemannHypothesisStatementsAndConsequences, ExplicitZetaBounds, AnalyticNumberTheoryPartI and LFunctions as far as the changed lines bear on them; nothing shared. The change adds no object.

Source independence: changed passages only; 0 passages compared with 0 sources, the change adding no text taken from a source (the division of Layer 9 is `main`'s, the rest is a section number); largest share and contents as in the earlier full review, the diff adding, removing and reordering no layer.

Research link: 8.6a is the explicit formula of Ihara (2006) and Ihara, Murty and Shimura (2009) for Euler–Kronecker constants and `L′/L(1, χ)`; 8.4a is Selberg's formula (Titchmarsh, Theorem 14.20) and 8.5a Ingham's theorem (1932). This rests on the README's references and on the roadmaps that cite these sections.

## Not verifiable

- Ingham, Chapter IV (8.5a): no legal copy; untouched by this change.
- Ihara (2006), Ihara–Murty–Shimura (2009), Titchmarsh Theorem 14.20, Davenport §§9, 12 and Lagarias–Montgomery–Odlyzko: as in the previous reviews; untouched by this change.
- The sampled sections (1.4a, 2.1, 2.5, 3.1, 3.2, 3.3, 4.1, 4.4, 5.2, 6.2, 6.4a, 7.2, 8.1, 8.9, and 9.5 apart from its number) lie in text the change does not touch and were not checked against their sources again.

## Source issues

- none

## For the human reviewers

- The decision on published sections moving from the family to general roadmaps was applied: this folder states §§8.4a, 8.5a, 8.6a, 8.7a and 9.5, and each states what the family's citing passages name.
- Not tested: the sources with the largest share of the added sections (Ihara 2006; Ihara–Murty–Shimura 2009) and Titchmarsh, Ingham and Davenport could not be read; the wording of 8.4a, 8.5a, 8.6a and 9.5 was not compared with them.
