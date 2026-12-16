# Review of HyperbolicDynamicsAndThermodynamicFormalism (pull request #6303 at e8f9cfb)

**Verdict:** accepted

**Summary.** An incremental re-review of the 64 lines changed since `f38aa10`, together with the pull request's title and description. The new §8.16 (the inclination lemma at a hyperbolic periodic orbit and the transitivity of the homoclinic relation) is correct as stated, its two Checks were recomputed, and the four Tau Ceti theorems and the Mathlib lemma it and §8.10 now name exist at the pins and say what the README says of them; there is no finding, so the change is accepted. Two small corrections and one format note remain, none blocking: the title and description do not mention §8.16, line-number locators remain in the older text, and §8.16 names no source. Nothing is left for the human reviewers.

## C01 — The title and description do not state the new §8.16 or the Tau Ceti theorems the roadmap now names

A reader of the description would not learn that this roadmap gains a fifteenth section, and one that is a theorem and not a definition. The title and the first sentence say "61 sections"; the table lists for this roadmap the fourteen sections 6.9 to 8.15; the opening says the pull request "adds no theorem of a research paper; theorems that a definition needs … are stated as targets, listed under the open points", and that list names §§8.8, 8.10, 8.14 and 8.15 only. At this head the README has `### 8.16 The inclination lemma and the transitivity of the homoclinic relation` (line 904), Scope no longer lists the inclination lemma among what the roadmap leaves out and names it among what Layer 8 owns (line 1201), and the contract with Tau Ceti gains four theorems at the pin (`Function.IsFixedPt.exists_isFixedPt_perturbation` for §8.10; the inclination lemma in a box, the graph of a transverse disc and the λ-lemma for linear hyperbolic maps for §8.16).

Text that would be right: "62 sections" in the title and first sentence; "8.16 the inclination lemma and the transitivity of the homoclinic relation" at the end of this roadmap's row; §8.16 added to the targets that definitions rely on ("§8.16 (the homoclinic relation of §8.11 is transitive, by the inclination lemma)"); and in the paragraph on this roadmap: "§8.11 no longer takes the generated equivalence relation: §8.16 proves the relation transitive. §§8.10 and 8.16 name the Tau Ceti theorems their routes start from (persistence of a fixed point; the inclination lemma in a box), and the contracts with Mathlib and Tau Ceti give the pinned revisions for the entries this pull request adds. The line numbers in the two Smale1967 locators of §§7.1 and 9.1 are replaced by printed pages."

## C02 — Untouched text: other sources are still cited by line numbers of a text extraction

Carried from the previous review, and for a separate pull request. The two Smale1967 locators it named are repaired (§7.1 now "p. 759", §9.1 now "pp. 757–760"). Seventy-one other lines of the README still give locators such as "(BowenRuelle1975, lines 96–103)" in §6.5 (line 338) or "(ClimenhagaThompson2016, lines 1687–1688)" in §1.1 (line 45), which a reader holding the published papers cannot resolve. The repair is the same: the theorem, section or printed page in place of the line numbers.

## N01 — §8.16 gives neither a source locator nor the sentence that it follows no source

§§8.10, 8.14 and 8.15 each say that the item follows no source and is derived here; §8.16 states the inclination lemma and transitivity with a route but with neither. One sentence would do: either that it is derived here from the Tau Ceti lemma by the route given, or a locator for the inclination lemma in a text already in the References.

## Previous findings

The previous report (of `f38aa10`) had no finding; its two small corrections stand as follows.

- C01 — repaired: the consumer entry now ends "Its §5.6 imports §6.9's exponential stable sets, as the stable sets of the elements of an action, and the fact that membership in them is an equivalence relation."
- C02 — partly repaired: §7.1 reads "(Smale1967, Part I, Section 1.3, p. 759; …)" and §9.1 "pp. 757–760"; line-number locators of other sources remain on 71 lines. Restated as C02 above, not blocking.

## Verified sound

| Target | Instances tried | Statement side | Computed on the instance | Result |
|---|---|---|---|---|
| §8.16 inclination lemma, first Check | f(u, v) = (2u, v/2), D = {(s, 1 + as)}, φ(u, v) = (v, u) | f^n(D) contains the graph of g_n over \|u\| ≤ r once 2^n ≥ r; g_n, g_n′ → 0 | u = 2^n s gives v = 2^(−n) + a4^(−n)u; needs \|s\| = \|u\|/2^n ≤ 1; g_n′ = a4^(−n) | holds |
| §8.16, non-transverse segment | {(0, v) : 1/2 ≤ v ≤ 1} | stays in the second axis, accumulates only on 0 | f^n gives {0} × [2^(−n−1), 2^(−n)], inside W^s(0); no graph over the first axis | holds; transversality is needed |
| §8.16 transitivity, second Check | field (sin x, −y(y + cos x)/(1 + y²)) | O₁, O₂ saddles, O₃ sink; first intersection tangent, second transverse, no third | Jacobians diag(1, −1), diag(−1, 1), diag(−1, −1/2) (∂_y at (π, 1): (−1·2 − 0)/4); on x = π, y′ = (y − y²)/(1 + y²) > 0 on (0, 1); y = 0 invariant | holds |
| §8.16 transitivity, degenerate cases | E^u_p = 0 (O₂ a sink); E^s_p = 0 (O₂ a source) | conclusion W^u(O₁) ⋔ W^s(O₃) | sink: W^u(O₂) = O₂ meets W^s(O₃) only if O₂ = O₃, conclusion is the first hypothesis; source: W^s(O₂) = O₂, so O₁ = O₂ | holds |
| §8.16 route (iii), slope step | derivative [[A, C], [0, B′]] on the stable axis, plane {(Lv, v)} | new slope (AL + C)B′⁻¹ | (Lv, v) ↦ (ALv + Cv, B′v); \|L′\| ≤ \|A\|\|B′⁻¹\|\|L\| + \|C\|\|B′⁻¹\|, C → 0 at 0 | holds |
| §8.16, equivalence relation | symmetric and reflexive (§8.11) plus one-sided transitivity applied twice | homoclinic relation transitive; equals its `Relation.EqvGen` | O₁→O₂→O₃ and O₃→O₂→O₁ each give one intersection; `Equivalence.eqvGen_eq : EqvGen r = r` | holds |
| §8.10, sentence on the Tau Ceti lemma | f(x) = 2x, g_b(x) = 2x + b at x = 0 | unique fixed point in a small ball, 1 − Dg invertible, d(y, 0) ≤ K\|g(0)\| | fixed point −b, 1 − 2 = −1 invertible, \|−b\| = 1·\|b\|; the lemma gives nothing at ζ ≠ 1, as the text says | holds |

The rows for every other statement stand as in the previous review, of `f38aa10`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §8.10 (*Needs:* line, changed) | PoincareBendixson §2.7 | yes (its README, line 554) | yes | unchanged since the previous review |
| Layer 8 Dependencies (changed) | PoincareBendixson §§2.7, 2.9; ComplexManifolds §§1.1–1.2 | yes | yes | only the Tau Ceti clause of the sentence changed |
| Downstream consumers (changed) | SubadditiveAndMultiplicativeErgodicTheorems §5.6 | yes (its README, lines 899, 916, 968) | yes | §5.6 takes the exponential stable sets of §6.9 |
| §9.1 (statement, changed in its source locator only) | ClassicalErgodicTheory §§0.3, 1.4, 5.2, 6.4, 8.1 | yes (its README, lines 239, 811, 1810, 2113, 2260) | yes | §0.3 defines `toralEndomorphism`; §1.4 item 4 gives strong mixing when no eigenvalue is a root of unity; §5.2 the upper entropy bound and `IsTopologicallyMixing`; §6.4 the Haar entropy and its equality with the topological entropy; §8.1 `IsMeasureOfMaximalEntropy` and Haar as one |
| §9.1 (statement, changed in its source locator only) | GeometryOfNumbersAndQuadraticArithmetic §4.2 | yes (its README, line 1087; the definition at line 1191) | yes | defines `measureEntropy μ T`, valued in [0, ∞], which §9.1 uses for the entropy of Haar measure; on main, unchanged by this pull request |

- Source locators checked against the text: 2. Smale1967 line 431 carries the printed page 759, and the definition of an Anosov diffeomorphism is at lines 453–454 on that page; Section 1.3 opens at line 381 (printed page 757, line 359) and its toral examples end at line 473 (page 760). §8.16, the one target of the seeded sample in a changed passage besides §9.1, cites no source (N01).
- Library declarations opened at the pins (Tau Ceti `f98bd9c`, Mathlib `9a422c5`, the revisions the two new contract blocks name): `Function.IsFixedPt.exists_isFixedPt_perturbation` (`TauCeti/Dynamics/FixedPoints/Persistence.lean`), `TauCeti.exists_graph_mem_image_iterate_lipschitzOnWith_tendstoUniformlyOn` (`TauCeti/Dynamics/LambdaLemma/Nonlinear.lean`), `TauCeti.exists_contDiffAt_graph_of_isInvertible` (`TauCeti/Analysis/Calculus/InverseFunctionTheorem.lean`), `TauCeti.exists_graph_tendstoUniformlyOn_iteratedFDeriv` (`TauCeti/Dynamics/LambdaLemma.lean`), `Equivalence.eqvGen_eq` (`Mathlib/Logic/Relation.lean`); the hypotheses and conclusions agree with the README's descriptions clause by clause. The eight contract entries moved under the pinned revisions were found at their files.
- Duplication: no roadmap on main or open states the inclination lemma for diffeomorphisms at a periodic orbit or the homoclinic relation; HeegaardFloer and MorseNovikov have a λ-lemma at zeros of vector fields, which the README's consumer note distinguishes. The pinned Tau Ceti has the box and linear forms only, which §8.16 cites and does not restate.
- Record: against the merge base no layer or item is removed or retitled; §8.16 takes the next free id of Layer 8.
- Dependency check: `depcheck: 37 roadmaps, 146 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all pass. The pull request changes no file outside the folders it owns.
- Elaboration of `Suggested.lean` (unchanged): 16 `sorry` warnings, no error, no `set_option`.
- Overlap check: read ClassicalErgodicTheory, PeriodicPointsOfHyperbolicToralAutomorphisms, HolderMapsBetweenManifolds, HartmanGrobmanTheorem; nothing shared. The one other open pull request that touches this folder merges cleanly with this one.
- Source independence: changed passages only; 2 passages compared with 1 source (Smale1967), none shared; §8.16 and the other added sentences cite no source and their wording was compared with the docstrings of the four Tau Ceti theorems, which they paraphrase as contracts do; largest share as counted earlier, BowenRuelle1975, 46 of 133 mentions; arrangement not compared again: the change adds a section, no layer.
- Research link: §8.11's homoclinic relation, now proved an equivalence relation in §8.16, is the one by which Buzzi, Crovisier and Sarig (2022) organise measures of maximal entropy of surface diffeomorphisms (BCS2022 lines 92–95); §§2.1 and 10.3 concern the flows of Tsujii and Zhang (2023). Rests on the README's Downstream consumers and on BCS2022.

## Not verifiable

- KatokHasselblatt1995, Bowen1975, FH2019, Walters1982, Newhouse1989, BowenWalters1972 and HirschPalisPughShub1970 are recorded as uncertified and were not read; no changed passage adds a locator into them.
- The description's statements about how it was checked have nothing in the pull request to compare with.

## Source issues

- none

## For the human reviewers

- none
