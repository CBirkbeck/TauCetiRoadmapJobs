# Review of SeveralComplexVariablesDictionary (pull request #8696 at 4f4854a)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired. §4.6 now defines properness, takes Hausdorff and second countable representatives, asks the source of a resolution and both surfaces of the factorization to be Hausdorff, proves the last step of the factorization from that hypothesis, and carries the plane with a doubled origin as a negative-control Check; the description now lists Milnor's fibration theorem. There is one small correction (the reason given for the Hausdorffness of the normalization in the independence route) and no format note; one question for the author stands; nothing is left for a human to decide.

## C01 — The independence route justifies the Hausdorffness of the normalization by a source's convention, not by the section that constructs it

In the route of the independence target of §4.6 (line 1407), the normalization is said to be Hausdorff by "PP16 Definition 2.22, a normalization being a complex analytic set of PP16 §2.1". That is true of PP16's normalization because PP16 builds Hausdorffness into the words "complex analytic set"; but the normalization the route uses is the one ComplexComparisonPartII §C0.6 constructs, and §C0.6 does not say that its source is Hausdorff, so an implementer is sent to a definition for what is here a (short) proof. The statement itself is true: the map is finite over a Hausdorff space, so points of different fibres are separated by preimages, and the points of one fibre are the branches at the image point (the stalk description of §C0.6), over a small neighbourhood of which the normalization is the disjoint union of the normalizations of the branches. A clause saying so, with §C0.6 as the reference, would make the sentence self-supporting. It would also be the place to say that the fibre product is Hausdorff and second countable (closed in `Ṽ₁ × Ṽ₂`, each `Ṽᵢ` a countable union of compact preimages), which §C0.6 asks of the spaces whose global components it constructs.

## Questions for the author

- (Carried from the previous review, untouched text.) §1.6 states Kashiwara's theorem "on every complex contact manifold" while Conventions 1 admits non-Hausdorff and non-paracompact manifolds and §1.5 asks for a paracompact `Y` in its gluing bullet. Are existence and uniqueness up to equivalence meant with no separation or paracompactness hypothesis? No counterexample and no proof at that generality was found, so this stays a question.

## Previous findings

- R01 — repaired: "Let `S` and `T` be two-dimensional complex manifolds whose underlying spaces are Hausdorff"; "from a complex manifold `Ṽ` whose underlying space is Hausdorff"; "A holomorphic map is **proper** when inverse images of compact sets are compact"; doubled-origin Check added.
- C01 (description omitted Milnor's fibration theorem) — repaired: the description's list now has the bullet "Milnor's fibration theorem in Milnor's form: for a holomorphic germ `f` at `0` of `ℂⁿ⁺¹` with `f(0) = 0`, the map `f/|f|` … is a smooth locally trivial fibration."

## Verified sound

| statement | instances tried | values computed on each side | result |
|---|---|---|---|
| §4.6 representatives | closed analytic subset of an open set of `ℂᴺ`; the supplier's hypothesis | subspace of `ℂᴺ`: Hausdorff, second countable; ComplexComparisonPartII §C0.8 takes `V` Hausdorff and second countable | holds; matches the supplier |
| §4.6 resolution | `π = id` on a manifold; blow-up of the `A₁` cone; doubled-origin source | no blow-up; `E² = −2`, Hausdorff source; excluded by the new hypothesis, as in §C0.8 | holds; PP16 §2.1 (PP16 line 209) and Definition 2.32 (line 585) read |
| §4.6 factorization | `u = id`; blow-up of `0 ∈ ℂ²`; doubled-origin plane over `ℂ²` | exceptional locus `∅`, zero blow-ups; locus `E ≅ ℙ¹`, `E² = −1`, one blow-up; `S` not Hausdorff, hypothesis fails | holds; R01 instance excluded; PP16 Proposition 3.12 (line 939) read |
| §4.6 factorization, last step (fibre count locally constant) | `z ↦ z²` on `ℂ ∖ {0}`; inclusion `ℂ ∖ {0} → ℂ`; doubled origin | count `2` everywhere, proper, Hausdorff; count `1 → 0` at `0`, not proper (preimage of a closed disc is a punctured disc); count `1 → 2` at `0`, proper, `S` not Hausdorff | holds; properness and Hausdorffness each used |
| §4.6 Check, doubled origin | compact `K ∋ 0`; composite of `k ≥ 1` blow-ups | `u⁻¹(K)` = two compact copies, compact; `u` locally biholomorphic everywhere, fibre over `0` has `2` points; last blow-up collapses a curve, so not locally injective | Check true and separates the hypothesis |
| §4.6 independence route, `Ṽ₃` Hausdorff | `p` in an exceptional fibre, `q` elsewhere; `p, q` in one resolution; two branches at a point | images differ in the Hausdorff normalization, preimages separate; separated in the Hausdorff source; fibre points separated by branch | true; the reason given for the normalization is C01 |
| Module docstring, §4.6 entry | wording against the README | "from a complex manifold with Hausdorff underlying space" on both sides | agrees |

The rows for statements the change does not touch stand as in the previous review, of `1d61539`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.6 | ComplexKahlerGeometry §3.4 | yes | yes | germs, singular loci |
| 4.6 | ComplexComparisonPartII §§C-1.1 and C0.1 | yes | yes | local models; coherent modules |
| 4.6 | ComplexComparisonPartII §C0.6 | yes | yes | components on Hausdorff second-countable spaces; finite normalization; Hausdorffness of its source not stated there (C01) |
| 4.6 | ComplexComparisonPartII §C0.8 | yes (added by this pull request) | yes | Hausdorff, second countable `V`; Hausdorff source; same properness |
| 4.6 | ComplexComparisonPartII §C1.10 | yes (added by this pull request) | yes | Hausdorff spaces, same properness; §4.6 now meets the hypothesis |
| 4.6 | ComplexComparisonPartII §§C0.5 and C1.9 | yes | yes | Check only |
| 4.6 | ResolutionOfSingularitiesCharacteristicZero §7.5 | yes | yes | |
| 4.6 | JetSchemesAndArcSpaces §7.4 | yes | yes | Check only |

- Source locators checked against the text this round: 4, all in PP16 (§2.1 Hausdorff convention, Definitions 2.22 and 2.32, Proposition 3.12); each supports the statement as written.
- Cross-roadmap citations resolved: the 8 rows above, on main and at this head for the two added sections of ComplexComparisonPartII, which did not change since the previous review.
- Automatic checks: all passed. Dependency check: `depcheck: 124 roadmaps, 563 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`, with DonaldsonThomasTheoryDictionary read at its open head. Elaboration of `Suggested.lean`: 9 warnings, all `sorry`; the only change to the file is one docstring clause.
- No file outside the two folders of the pull request changes; no unit of the folder changes fingerprint against the base (the roadmap is new).
- Pull request's text against this head: the Hausdorff sentence of the "Supplier additions" paragraph and the seven listed headline theorems agree with §4.6, the Summary and `Suggested.lean`; the diff adds no section, target or source.
- Filed text: one section compared (the geometric genus unit of board issue 41464, changed passages only); departures: none. The filed unit names the resolution informally; stating its hypotheses is no departure.

Overlap check: read WrappedFukayaCategoriesDictionary, RealAnalyticGeometry, SteinFunctionAlgebras, SymplecticContactAndFloerTopologyDictionary, MixedHodgeModulesAndIrregularHodgeTheory; shared objects each have one owner, cited here: complex contact manifolds (WrappedFukayaCategoriesDictionary §10.3), Oka–Weil and semianalytic sets (RealAnalyticGeometry §§3.1, 1.0), Stein manifolds (SteinFunctionAlgebras §0.2), the Kashiwara–Malgrange filtration (MixedHodgeModulesAndIrregularHodgeTheory §4.2). The change adds no object.

Source independence: changed passages only; 5 passages compared with 1 source (PP16 §2.1, Definitions 2.22 and 2.32, Proposition 3.12), none shared beyond the forced phrase for properness; largest share GS26, 38 of about 180 locators, as before; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: the definitions are the vocabulary of the main theorems of Kusakabe 2024 (Theorem 1.2), Bera–Verma 2024 (Theorem 1.1), Gunningham–Safronov 2026, Kim 2025, Savale–Xiao 2025, Konno–Lin–Mukherjee–Muñoz-Echániz 2026 and Fernández de Bobadilla–Pełka 2024 (Question 1.2); rests on the README's Downstream consumers and on those sources read at their locators.

Scope: mainstream mathematics — field `math.CV`; headlines are classical (Kashiwara, Kobayashi, Shilov, Milnor) and stated in GS26 (Duke Math. J. 175, 2026), KLMM26 (Duke 175, 2026), Sea19 (Bull. AMS 56, 2019); consumers in Ann. of Math. 199–200 and Invent. Math. 238 (2024); venues from the filed DOIs, not publisher pages; no cited author matches the pull request's author.

## Not verifiable

- SKK73, BG77 and GR84 are recorded as paywalled and cited by locator alone; not opened.
- The proofs PP16 points to for Proposition 3.12 (Hartshorne, Cutkosky, in the algebraic category) were not opened; the statement was checked at PP16 and on the instances above.

## Source issues

- none

## For the human reviewers

- none
