# Review of DGAInfinity (pull request #6552 at 3e1c2d3)

**Verdict:** accepted

**Summary.** An incremental re-review of the 18 lines changed since `45a2268`, all in §2.5 and the References, together with the pull request's title and description. The previous report had no finding; its three small corrections on §2.5 are repaired: the categorical definition now cites the two sections of *Category of A∞-categories* that state it, the 2015 paper has a References entry, and the `k = l = 1` equation, which I recomputed from Conventions 5 and 8, now carries the right overall sign and names its unsuspension. The folder is accepted with no finding; there are two small corrections (the new References entry gives the pages of a second article under the first one's title; one carried on untouched text) and three format notes, none blocking. The title and description agree with this head. Nothing is left for a human to decide.

## C01 — The new References entry gives two articles' issue numbers and pages under one title

A reader who looks up "No. 46, 1552--1623" under the title given (References, lines 2270–2273) finds another article. In *Theory and Applications of Categories* 30 (2015), No. 45, pp. 1501–1551 is "A∞-morphisms with several entries", and No. 46, pp. 1552–1623 is "Homotopy unital A∞-morphisms with several entries", by the same author (the journal's abstract pages for the two issues). The arXiv text 1205.6072v1 contains both, and the passage §2.5 cites (§0.25) is in the first. Either drop "and No. 46, 1552--1623", or name the second article with its own title.

## C02 — Untouched text: §0.2 (README line 294) names `TauCeti.ReducedTensorWords.coalgHomEquivTaylor`, which the pinned Tau Ceti does not declare

§2.5 rests on §0.2 for the correspondence between coalgebra maps and their Taylor coefficients, and that name occurs nowhere at the pin (also at lines 976 and 2019). The pin has `LinearMap.IsConilpotent.coalgHomEquiv` (`TauCeti/LinearAlgebra/TensorCoalgebra/Cofree.lean`). The open pull request #5319, which also changes this folder, already replaces the name, so nothing is asked here.

## N01 — The Downstream consumers list does not name WrappedFukayaCategoriesDictionary, the roadmap that uses §2.5

One entry naming §2.5 and the other sections that roadmap cites (§§2.3, 2.4, 5.2, 5.5, 7.3) would let a reader of this roadmap find its user. Unchanged since the previous review.

## N02 — "go to an element of `C(F(X_0, Y_0), F(X_k, Y_l))` of degree `1 − k − l`" (line 709) reads as the degree of the value

"components, multilinear maps of degree `1 − k − l` into `C(…)`" says what is meant. Unchanged since the previous review.

## N03 — Untouched text: the References link for *Category of A∞-categories* (line 2267) returns 404

arXiv math/0210047, the version whose numbering line 716 now cites, is an open copy.

## Previous findings

The previous report (at `45a2268`) had no finding (no R-numbered point). Its small corrections and format notes:

- C01 — repaired: line 716 now cites "*Category of A∞-categories*, §3.2 and §5.3, numbered as in arXiv v7"; both sections state the many-object form; the one-object Check keeps the 2015 paper's §0.25.
- C02 — repaired: References entry at lines 2270–2273, with arXiv link and "numbered as in arXiv v1"; its journal data: C01 above.
- C03 — repaired: lines 727–730 read `(−1)^{|f||g|} (m₁ F^{(1,1)}(f, g) + F^{(1,1)}(m₁ f, g) + (−1)^{|f|} F^{(1,1)}(f, m₁ g))` with the unsuspension `φ_{kl} ∘ (s^{⊗k} ⊗ s^{⊗l}) = s ∘ F^{(k,l)}`.
- C04 — not repaired (untouched text): carried as C02.
- N01, N02, N03 — not repaired: carried under the same numbers.
- The question on the journal numbering of the 2015 paper is settled by the entry's "numbered as in arXiv v1".

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §2.5: `k = l = 1` equation, as changed | general `\|f\|`, `\|g\|`; odd–odd; even–even | `b₂(sx⊗sy) = (−1)^{\|x\|} s m₂(x,y)`; `φ₁₁(sf⊗sg) = (−1)^{\|f\|} sF¹¹`; length-two part `φ₁₀⊗φ₀₁ + (−1)^{(\|f\|−1)(\|g\|−1)} φ₀₁⊗φ₁₀`; result `D = (−1)^{\|f\|\|g\|}(m₁F¹¹ + F¹¹(m₁f,g) + (−1)^{\|f\|}F¹¹(f,m₁g))` | equals the text | none |
| §2.5: "differential of `F^{(1,1)}` in its Hom complex" | `F¹¹` of degree `−1` | `dF = m₁∘F − (−1)^{−1} F∘d_⊗ = m₁F¹¹ + F¹¹(m₁f,g) + (−1)^{\|f\|}F¹¹(f,m₁g)` | equals the bracket | none |
| §2.5: unsuspension formula | `(k,l) = (1,0), (0,1), (1,1)` | `φ₁₀(sf) = sF¹⁰f`, `φ₀₁(sg) = sF⁰¹g`, `φ₁₁(sf⊗sg) = (−1)^{\|f\|}sF¹¹(f,g)`; degrees `0, 0, −1 = 1−k−l` | consistent with Convention 8 for `b_n` | none |
| §2.5: cohomology consequence | `f`, `g` cycles | right side `(−1)^{\|f\|\|g\|} m₁F¹¹(f,g)`, exact; `[F⁰¹g][F¹⁰f] = (−1)^{\|f\|\|g\|}[F¹⁰f][F⁰¹g]` | agrees | none |
| Check 2 against the changed equation | `F¹¹ = 0`, odd–odd | right side `0`; left `(id⊗g)(f⊗id) − (−1)^{\|f\|\|g\|}(f⊗id)(id⊗g) = (−1)^{\|f\|\|g\|}f⊗g − (−1)^{\|f\|\|g\|}f⊗g = 0` | agrees | none |
| Locators of line 716 | Lyu03 arXiv v7 | §3.2 (Lyubashenko2003 lines 444–473): tensor of cocategories has objects `Ob × Ob`; homomorphism `TA⊗TC → TB` determined by `φ_{nm}`, `φ₀₀ = 0`. §5.3 (lines 885–892): one commuting with the differentials is an `A∞` functor in a generalised sense | supports the sentence | none |
| Locator of Check 1 | Lyu15 arXiv v1 | §0.25 (Lyubashenko2015 lines 526–540): morphisms with `n` arguments of `A∞` algebras as augmented DG coalgebra maps, vanishing on `T⁰⊗…⊗T⁰` | supports the Check (one object) | none |
| References entry | journal pages | No. 45, 1501–1551: this title; No. 46, 1552–1623: "Homotopy unital A∞-morphisms with several entries" | C01 | C01 |

The rows for untouched statements stand as in the previous review, of `45a2268`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.5 | no other roadmap (Conventions 5, 8; §§0.2, 2.3; Tau Ceti `TauCeti.tensorEnrichedCategory`) | own units at this head; the declaration at the pin (`TauCeti/CategoryTheory/Enriched/TensorProduct.lean`) | yes | §0.2's Lean name: C02 |

- Changed passages: 12 insertions and 6 deletions in `README.md` (the citation at line 716, the equation at lines 727–733, one References entry); no heading, layer or Lean declaration changed; 12 layers kept; against the base the folder has 49 insertions and no deletion.
- Source locators checked: 2 in Lyu03 arXiv v7 (§3.2, §5.3), 1 in Lyu15 arXiv v1 (§0.25), the journal data of the new entry on the journal's two abstract pages.
- Library declarations opened at the pin: `TauCeti.tensorEnrichedCategory`; `LinearMap.IsConilpotent.coalgHomEquiv` (`TauCeti/LinearAlgebra/TensorCoalgebra/Cofree.lean`); `coalgHomEquivTaylor` occurs nowhere.
- Cross-roadmap citations resolved: the consumer WrappedFukayaCategoriesDictionary at this head cites §2.5 in its §7.1, scope paragraph and contract, with the 2015 paper scoped to one-object categories, matching the section.
- Pull request's text: title and description read against the head; the description names DGAInfinity as a supplier addition (a new section at the end of a layer, and the References entry), and its statement of the outside diff (the two supplier READMEs) matches `git diff --stat`; no sentence contradicted, no change unstated. No change outside the three folders the pull request owns.
- Overlaps: the four other open pull requests that change this folder (#3364, #5319, #5417, #6567) merge cleanly with this head; no cited id dropped; no id added twice.
- Dependency check: `depcheck: 37 roadmaps, 150 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean`: three `sorry` warnings (lines 101, 114, 125), nothing else; the file is unchanged since `45a2268`.

Overlap check: read LocalizationOfDGCategories (open), HochschildHomologyAndHKR, ZigzagPreprojective, RationalHomotopyModels (main) as in the previous review; nothing shared; the change bears on none of them.

Source independence: changed passages only: 3 passages (the citation sentence, the `k = l = 1` equation, the References entry) compared with 2 sources (Lyu03 arXiv v7; Lyu15 arXiv v1), none shared; the equation is in this roadmap's own left-acting convention, not Lyubashenko's right-acting notation; largest share Lyu03, 2 of 3 locators in the changed passages; no layer added, removed or reordered, so the arrangement was not compared.

Research link: the headlines are Kadeishvili's minimal-model theorem, homotopy inversion of `A∞` quasi-isomorphisms, Keller's derived Morita theory (1994) and Koszul duality; §2.5 is the notion (Lyubashenko 2003, 2015) in which Ganatra–Pardon–Shende state the Künneth functor of wrapped Fukaya categories. Rests on the README overview and the consumer's §7.1.

## Not verifiable

- The seeded-sample targets (§§0.1, 0.3, 2.2, 2.3, 3.1, 4.1–4.3, 5.1, 7.3, 8.1, 8.3, 9.3, 10.3, 10.4) lie in untouched text the change does not affect; they were not read against their sources in this incremental re-review.
- The full text of the journal version of *A∞-morphisms with several entries* was not read (only its abstract pages, for the journal data); the README cites the arXiv v1 numbering, which was read.

Automatic checks set aside as false positives: the citation lead that §0.1's `TauCetiRoadmap.DGAInfinity.InternalGrading.IsHomogeneous` is declared nowhere, although `Suggested.lean` declares it inside the namespace `TauCetiRoadmap.DGAInfinity`.

## Source issues

- none

## For the human reviewers

- none
