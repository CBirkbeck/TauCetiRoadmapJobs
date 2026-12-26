# Review of SeveralComplexVariablesDictionary (pull request #8696 at 64a558f)
**Verdict:** accepted

**Summary.** Accepted: the small correction of the previous review is repaired, and the repaired passage of §4.6 (the fibre product is Hausdorff and second countable; the normalization is Hausdorff by finiteness and the stalk description) is correct on the instances computed below. The title and description agree with this head except for one small correction about what the pull request changes in ComplexComparisonPartII; there is one format note. One question for the author stands; nothing is left for a human to decide.

## C01 — The description's account of the changes to ComplexComparisonPartII is incomplete, and its validation line reads as if no other folder changed

A reader who relies on the description expects the supplier's folder to gain three sections, their list entries and the Grauert declarations, and nothing else. At this head the supplier's `Suggested.lean` also rewrites existing lines of its module docstring: the entries for C-1 and C0 in the list of targets not statable at the pins now say that `ComplexAnalyticSpace` is realised by `TauCeti.ComplexAnalyticSpace` and that only the analytification functors, Oka's coherence and the closed analytic subsets are missing (nine lines removed against the base, two imports added), and §C1.10 of its README has a paragraph naming the five declarations. The validation line, which says that no path changes outside the roadmap's folder, stands beside this: two files of `TauCetiRoadmap/ComplexComparisonPartII/` change.

A sentence in the "Supplier additions" paragraph would make it right, for instance: "Its module docstring is revised where the pinned Tau Ceti now has the carrier: the C-1 and C0 entries say what `TauCeti.ComplexAnalyticSpace` provides and what is still missing"; and the validation line would read "no path changes outside this roadmap's folder and `TauCetiRoadmap/ComplexComparisonPartII/`".

## N01 — Two open pull requests add ComplexComparisonPartII §C-1.6

This pull request and the open revision of ComplexComparisonPartII each add a section numbered C-1.6 to that roadmap; the second to merge renumbers its addition and its citations. The description's shared-folder order already puts this pull request first.

## Questions for the author

- (Carried, untouched text.) §1.6 states Kashiwara's theorem "on every complex contact manifold" while Conventions 1 admits non-Hausdorff and non-paracompact manifolds and §1.5 asks for a paracompact `Y` in its gluing bullet. Are existence and uniqueness up to equivalence meant with no separation or paracompactness hypothesis? No counterexample and no proof at that generality was found, so this stays a question.

## Previous findings

- C01 (the reason given for the Hausdorffness of the normalization) — repaired: "The normalization is finite over a Hausdorff space, so points over distinct points are separated … over a small neighbourhood of a point `y` it is the disjoint union of the normalizations of representatives of the branches at `y`"; the fibre product sentence was added as suggested.

The previous review had no finding (R).

## Verified sound

| statement | instances tried | values computed on each side | result |
|---|---|---|---|
| §4.6 independence route: fibre product Hausdorff, second countable | `V = ℂ²`, `Ṽ₁ = Ṽ₂ = Bl₀ℂ²`; `V` covered by closed balls `B̄_n` | fibre product = diagonal ∪ `E × E`, closed in the product; `π⁻¹(B̄_n)` compact, finitely many charts each, countable atlas | holds; matches §C0.6's hypothesis for global components |
| same instance, the dominating resolution | components of the fibre product | `E × E` lies over `0`, discarded; the diagonal ≅ `Bl₀ℂ²` is normal and smooth; `Ṽ₃ = Bl₀ℂ²`, zero further blow-ups | consistent with the route |
| normalization Hausdorff, points of one fibre | node `xy = 0` at `0`; cusp `y² = x³`; Whitney umbrella `x² = y²z` at `(0,0,z)`, `z ≠ 0`, and at `0` | closure `ℂ{x} × ℂ{y}`, 2 points on 2 disjoint lines; `ℂ{t}`, 1 point; 2 branches, 2 points; irreducible, 1 point | holds; counts agree with PP16 Proposition 2.23 |
| normalization Hausdorff, is the second clause needed | line with doubled origin over `ℂ` | finite fibres, compact preimages, 2 unseparated points over `0`; excluded since `ℂ{z}` is integrally closed, so 1 point over `0` | first clause alone does not suffice; the stalk clause does the work |
| normalization, points of different fibres | `p, q` over `y ≠ y′` in the Hausdorff closed subset of `Ṽ₁ × Ṽ₂` | disjoint opens around `y, y′`; their inverse images disjoint | holds |
| `Ṽ₃` Hausdorff | `p` in a resolved neighbourhood, `q` outside; both in one | separated by the Hausdorff normalization after shrinking; separated in the Hausdorff source of §C0.8 | holds |

The rows for statements the change does not touch stand as in the previous review, of `4f4854a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.6 | ComplexKahlerGeometry §3.4 | yes | yes | germs, singular loci |
| 4.6 | ComplexComparisonPartII §§C-1.1 and C0.1 | yes | yes | local models; coherent modules |
| 4.6 | ComplexComparisonPartII §C0.6 | yes | yes | global components on Hausdorff second-countable spaces; finite normalization; "its stalk description by integral closure in the total ring of fractions", which the new clause uses |
| 4.6 | ComplexComparisonPartII §C0.8 | yes (added by this pull request) | yes | Hausdorff source of a resolution |
| 4.6 | ComplexComparisonPartII §C1.10 | yes (added by this pull request) | yes | text unchanged but for a paragraph naming the Lean declarations |
| 4.6 | ComplexComparisonPartII §§C0.5 and C1.9 | yes | yes | Check only |
| 4.6 | ResolutionOfSingularitiesCharacteristicZero §7.5 | yes | yes | |
| 4.6 | JetSchemesAndArcSpaces §7.4 | yes | yes | Check only |

- Source locators checked against the text this round: 2, both in PP16 (Definition 2.22, PP16 line 442; Proposition 2.23, PP16 line 451: the fibre of the normalization over a point has as many points as the germ has branches). Each supports the sentence that cites it.
- Cross-roadmap citations resolved: the 8 rows above; §C0.6 read on main, §§C0.8 and C1.10 at this head.
- Automatic checks, run again at this head: `depcheck: 159 roadmaps, 850 edges, 0 problem(s)`; `sections: 0 finding(s)`, with DonaldsonThomasTheoryDictionary read at its open head. Elaboration of `Suggested.lean`: 9 warnings, all `sorry`; the file did not change since `4f4854a`.
- The pull request's text against this head: title, the summary block, the four layer sentences, the seven listed headline theorems, the three supplier sections (§§C-1.6, C0.8, C1.10 with their hypotheses), the Grauert signature (two `T2Space` instances, compact preimages, `IsFinitePresentation`, arbitrary `q`) and `core = true` agree with the files; the one disagreement is C01.
- No unit of the folder changes fingerprint against the base (the roadmap is new). The diff adds no section, target, source or layer.
- Filed text: one section compared (the geometric genus unit of board issue 41464, changed passage only); departures: none.

Overlap check: read WrappedFukayaCategoriesDictionary, RealAnalyticGeometry, SteinFunctionAlgebras, SymplecticContactAndFloerTopologyDictionary, ComplexComparisonPartII; shared objects each have one owner, cited here: complex contact manifolds (WrappedFukayaCategoriesDictionary §10.3), Oka–Weil and semianalytic sets (RealAnalyticGeometry §§3.1, 1.0), Stein manifolds (SteinFunctionAlgebras §0.2), normalization and global components (ComplexComparisonPartII §C0.6). The change adds no object.

Source independence: changed passages only; 1 passage compared with 1 source (PP16 Definition 2.22 and Proposition 2.23), none shared; largest share GS26, 38 of about 180 locators, as before; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: the definitions are the vocabulary of the main theorems of Kusakabe 2024 (Theorem 1.2), Bera–Verma 2024 (Theorem 1.1), Gunningham–Safronov 2026, Kim 2025, Savale–Xiao 2025, Konno–Lin–Mukherjee–Muñoz-Echániz 2026 and Fernández de Bobadilla–Pełka 2024 (Question 1.2); rests on the README's Downstream consumers and on those sources read at their locators.

Scope: mainstream mathematics — field `math.CV`; headlines are classical (Kashiwara, Kobayashi, Shilov, Milnor) and stated in GS26 (Duke Math. J. 175, 2026), KLMM26 (Duke 175, 2026), Sea19 (Bull. AMS 56, 2019); consumers in Ann. of Math. 199–200 and Invent. Math. 238 (2024); venues from the filed DOIs, not publisher pages; no cited author matches the pull request's author.

## Not verifiable

- SKK73, BG77 and GR84 are recorded as paywalled and cited by locator alone; not opened.
- The description's sentence on the review and red-team rounds that preceded the port describes the history of the work, not the files; not checked.

Automatic checks set aside as false positives: the check that the pull request changes nothing outside the roadmap folder reported the two files of `TauCetiRoadmap/ComplexComparisonPartII/` (existing docstring lines of its `Suggested.lean` are rewritten, so the change is not a pure addition); that folder is one this pull request carries as its own and is reviewed separately, so it is no change outside the folders under review. What the description should say of it is C01.

## Source issues

- none

## For the human reviewers

- none
