# Review of IndexTheory (pull request #5314 at 583ae4d)

**Verdict:** accepted

**Summary.** An incremental re-review: no line of the folder changed since `963e02f`, so this round read the pull request's title and description against the folder's change and against this head. Every sentence that bears on IndexTheory holds: the one gap this folder closes, `smooth-surface-classification`, is a citation of GeometricTopology §1.7 at all five places, §1.7 is on `main` and unchanged at this head, and the count of 14 gap declarations turned into citations agrees with the tokens the ten READMEs lose. Accepted, with one small correction and two format notes carried from the previous review, all three about untouched text and none blocking; nothing is left for a human to decide.

## C01 — Untouched text: README §3.4 (lines 690 and 707) and the supplier contracts (lines 1694 and 1723–1726) still declare `gap:banach-gfinite-density`, but CompactGroupsPartII §2.1 on `main` already states the density

An implementer of §3.4 is sent to CompactGroups for a theorem that CompactGroups does not state, while RepresentationTheory/CompactGroupsPartII §2.1 ("G-finite vectors in Banach representations", with `gFiniteSubmodule_dense`) is on `main` with the hypotheses of the contract: a compact Hausdorff group, a complete complex normed space, continuous linear automorphisms with continuous orbit maps, G-finite meaning a finite-dimensional orbit span. CompactGroupsPartII does not name IndexTheory, so the citation creates no cycle. The repair, for a separate pull request, would cite CompactGroupsPartII §2.1 in place of the token in §3.4's route and *Needs:* line and in the TopologicalKTheory contract, and turn the "What CompactGroups must provide" sentence into a citation of that section under From TauCetiRoadmap.RepresentationTheory. The gap is inherited from `main`; this pull request does not introduce it, and its description does not claim to close it.

## N01 — Untouched text: the From Mathlib contract omits four of the names §1.6 consumes

`ZerothHomotopy`, `Joined.mul`, `ContinuousLinearMap.IsFredholm.id` and `ContinuousLinearMap.IsFredholm.comp` appear in §1.6's *Needs:* line (lines 380–381) but not in the contract. One added bullet would make the two lists agree.

## N02 — Untouched text: the monoid isomorphism of §1.6 (lines 348–356) carries no locator

The bijection above it cites Freed, display (3.13). A locator at "descends to an isomorphism of monoids" would let a reader check the group statement as well.

## Previous findings

The previous review of this folder (at `963e02f`) had no finding. Its remarks:

- C01, the inherited gap `banach-gfinite-density`: not repaired; lines 690, 707, 1694 and 1723 are unchanged ("What CompactGroups must provide (gap:banach-gfinite-density): for a compact Hausdorff group acting on a complex Banach space …"). Carried as C01.
- N01, the From Mathlib contract: not repaired, untouched. Carried as N01.
- N02, the §1.6 isomorphism without a locator: not repaired, untouched. Carried as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §7.4, line 1324 (cites GeometricTopology §1.7): closed connected oriented X and Σ with `b₁ = 2g` are diffeomorphic | g = 3: X = `T² # T² # T²`; g = 0: `ℂP¹`; g = 1: `T²` | X: χ = 3·0 − 2·2 = −4, b₁ = 2 − χ = 6; §1.7's genus `(2 − χ − b)/2` = (2 + 4 − 0)/2 = 3 = g. g = 0: χ = 2, b₁ = 0. g = 1: χ = 0, b₁ = 2 | holds | none |
| Same, negative control on orientability | closed non-orientable surface with k = 7 crosscaps | `rank H₁(;ℚ)` = k − 1 = 6 = b₁ of genus 3, but χ = 2 − 7 = −5 ≠ −4; §7.4 orients X and Σ by their holomorphic atlases | hypothesis present | none |
| Contract paragraph (lines 1709–1714) against §1.7's text | annulus (g = 0, b = 2); once-holed torus (g = 1, b = 1) | annulus: rank H₁ = 2g + b − 1 = 1 ≠ 2g = 0; once-holed torus: 2 = 2g by coincidence; the contract says "closed", as §1.7 does | agrees | none |
| Description: "14 gap declarations become ordinary citations: 12 … 1 … 1" | tokens present on `main` and absent at the head, per README | ChromaticHomotopyTheory 4 (2 of them stated in its own §5.0, so 2 citations), GeneralAlgebraicKTheoryPartII 6, InverseGalois…PartII 4, Hermitian… 1, IndexTheory 1: 2 + 6 + 4 = 12; 12 + 1 + 1 = 14; five consumer READMEs | agrees | none |

The rows for the untouched statements (`normPath_iff_index_eq`, `exists_index_eq`, the CompactGroupsPartII §2.1 comparison) stand as in the previous review, of `963e02f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.4, third proof (line 1324), *Needs:* (line 1353), Layer 7 Dependencies (line 1414), Scope (line 1564), From TauCetiRoadmap.GeometricTopology (line 1711) | GeometricTopology §1.7 | yes, on `main` (its line 713) and at this head, the unit's text identical | yes: exactly one standard model for each compact connected smooth surface; `rank H₁(F; ℚ) = 2g` for closed F | unchanged since `963e02f` |

- Pull request text against the head: the title, "Citations in 5 consumer roadmaps", "1 of a section that `main` already had (IndexTheory `gap:smooth-surface-classification`, on GeometricTopology §1.7)", "README files (10)" and "Every cited roadmap is on `main`" agree with the head. The folder's change against the base is 25 lines of README (11 insertions, 14 deletions) at five places, all turning the token into the citation; no heading, layer or Lean declaration is removed or added, so the description leaves no change of this folder unstated. The paragraph on other open pull requests names every one that edits this README and gives the rule "whichever merges second gets `main` merged in".
- Source locators checked against the text: 0. No passage changed; none of the sampled targets lies in changed or affected text; the README flags no locator as unverified.
- Library declarations: none newly named. The elaborated types of the three declarations of `Suggested.lean` carry every binder of the README statements.
- Cross-roadmap citations resolved: GeometricTopology §1.7 (row above); CompactGroupsPartII §2.1 (C01); PseudodifferentialOperators "P4.2" (line 431) is §4.2 "Global quantization and symbol recovery" of its Layer 4 (P4) on `main`.
- Automatic checks: all pass on this head; one gap inherited from `main` (C01). Dependency check: `depcheck: 28 roadmaps, 129 edges, 0 problem(s)`, no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `Suggested.lean` warns only `declaration uses sorry`, at lines 52 and 64.
- Merge base against head: 8 layers on both sides, none removed, retitled or added; the only remaining `gap:` token in the folder is `banach-gfinite-density`. The diff outside the ten folders the pull request owns is empty.

Overlap check: read PseudodifferentialOperators, OperatorKTheory and SeibergWittenTheory (on `main`; the open copies of PseudodifferentialOperators are in tree-wide pull requests, and the list by results and headings is empty); nothing shared. The smooth classification of compact surfaces is owned by GeometricTopology §1.7 alone. No open pull request drops an id this README cites.

Source independence: changed passages only; 0 passages compared with 0 sources, since no passage of the folder changed since `963e02f`; largest share of the README's locators Atiyah–Singer I; contents not compared, since no layer is added, removed or reordered.

Research link: the roadmap proves the Atiyah–Singer index theorem (Atiyah and Singer, 1968), its cohomological formulas and the Atiyah–Bott holomorphic Lefschetz formula (1968); the changed §7.4 is Riemann–Roch for compact Riemann surfaces as an instance of the index formula. Rests on the README's overview and References.

## Not verifiable

- The fifteen sampled targets (1.5, 1.6, 2.2, 2.4, 2.5, 3.5, 4.3, 5.2, 5.5, 6.4, 7.1, 7.3, 7.5, 7.6, 8.2) lie in text unchanged since the reviewed head; in this incremental round their locators were not opened.
- The description's statements about the nine other folders were read only where they bear on IndexTheory (the gap count and the list of consumer roadmaps); each of those folders has its own review.

## Source issues

- none

## For the human reviewers

- none
