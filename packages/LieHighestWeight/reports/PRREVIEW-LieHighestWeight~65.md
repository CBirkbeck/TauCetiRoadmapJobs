# Review of LieHighestWeight (pull request #4629 at 5ec944d)
Folder: `TauCetiRoadmap/RepresentationTheory/LieHighestWeight/`
**Verdict:** accepted

**Summary.** Accepted with no blocking findings in this incremental re-review of zero changed folder lines. The description now accurately records that §8.5 still lists the compact Albert Jordan identity. Two earlier small corrections and one format note remain, none blocking; the two corrections concern text unchanged by this pull request and belong in a separate pull request. Fingerprint classifications could not be verified; there is no additional question for human reviewers.

## C01 — Untouched text: README §8.5 and the Suggested.lean docstring omit the pinned compact Albert carrier

The module docstring of `TauCetiRoadmap/RepresentationTheory/LieHighestWeight/Suggested.lean`, lines 47–49, says the compact F₄ headline lacks its Albert carrier. The pin defines `TauCeti.CompactAlbertAlgebra` in `TauCeti/Algebra/AlbertAlgebra/Compact.lean`, line 130, with three scalar diagonal entries and three division-octonion entries over ℝ. Its Jordan instance is in `Compact/Jordan.lean`, line 71, and its determinant in `Compact/Determinant.lean`, line 116. Thus the stated obstacle is absent; the previous review's compact F₄ signature probe remains applicable, since neither the signatures nor the library pins changed.

In a separate pull request, record these implementations beside the full statements in README §8.5, lines 1664–1690, correct the docstring, and state the compact F₄ dimension and negative-definite Killing-form headline on this carrier.

## C02 — Untouched text: nine README source citations use private extraction line numbers

In `TauCetiRoadmap/RepresentationTheory/LieHighestWeight/README.md`, lines 170, 171, 556, 1340, 1507, 1540, 1876, 1886 and 2090 include extraction line numbers alongside published locators. Readers holding the sources cannot resolve those numbers. In a separate pull request, remove the extraction-line parentheticals and keep the adjacent theorem, equation, section and printed-page locators.

## N01 — The library names in §8.6's Needs paragraph could identify declarations precisely

In `TauCetiRoadmap/RepresentationTheory/LieHighestWeight/README.md`, lines 1968–1970, `TauCeti.E6Minuscule` and `TauCeti.E7Minuscule` are namespaces; their `serreRepresentation` declarations are in `TauCeti/Algebra/Lie/E6/Minuscule/Basic.lean`, line 206, and `E7/Minuscule/Basic.lean`, line 164. The exterior-power declaration is `ExteriorAlgebra.exteriorPower` (`Mathlib/LinearAlgebra/ExteriorAlgebra/Basic.lean`, line 79). Naming these declarations would make the pointers searchable.

## Previous findings

The review of `ff00df2` had no R-numbered findings. Its other remarks are accounted for here:

- C01 — repaired: the EuclideanJordanAlgebras description entry now says the Jordan identity is a Tau Ceti instance “which LieHighestWeight §8.5 still lists among its targets”; README lines 1671–1672 agree.
- C02 — not repaired: the compact Albert carrier remains absent from the completion record and is still described as missing in the docstring; carried as C01, for a separate pull request.
- C03 — not repaired: all nine extraction-line citations remain at the same lines; carried as C02, for a separate pull request.
- N01 — not repaired: §8.6 still gives the two namespace names and unqualified exterior-power name; carried as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §8.5 Jordan identity, cited by the corrected description | Diagonal A=(1,2,3), B=(4,5,6) | (A∘B)∘A²=(4,40,162); A∘(B∘A²)=(4,40,162) | agrees with the pinned instance | description repaired |
| §8.3 determinant comparison, cited by the description | Diagonal (2,3,5) | det=30; (10³−3·10·38+2·160)/6=30 | matching normalization | none |
| §9.4 ordinary orbit theorem, newly cited by AutomorphicFormsOnReductiveGroups §2.2 | gl₂, labels (5,2), (5,−2), (6,2) | (χ(C),χ(I))=(3,5),(3,5),(3,6); W exchanges the first two labels and fixes the central coordinate | citation preserves the translated convention | consumer pointer repaired |

The rows for untouched statements stand as in the previous review, of `ff00df2`.

- Sources: 0 new or changed locators; none of the seeded targets falls in a changed passage of this folder. No new source certification or one-tactic probe was required.
- Library evidence reopened: 6 declarations at the file/line locations above; the compact carrier, Jordan instance and determinant match §8.5's objects.
- Citations: the changed AutomorphicFormsOnReductiveGroups §2.2 citation resolves to LieHighestWeight §9.4, lines 2248–2301, including the ordinary orbit theorem and exhaustiveness; the description's §8.3/§8.5 pointers resolve.
- Record and scope: 0 folder lines changed since `ff00df2`; against the merge base, 6 section headings added, 0 removed, no layer retitled and no Lean declaration changed. The family metadata has `core = true`.
- Automatic checks: all supplied checks passed, including the targeted build, dependency, section and supplier-gap checks. Independently rerun targeted build and direct elaboration passed with 15 `sorry` warnings only; the signature probe printed all 25 actual declarations, with no missing standing binder found.
- Dependency output: `depcheck: 170 roadmaps, 1170 edges, 0 problem(s)`. Section output: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- PR text and outside paths: the title and relevant description entries match this folder's change; the diff contains 91 READMEs, 15 Suggested.lean files and the named classification record, all within the expressly included scope.
- Filed text: none found.

Overlap check: read the scopes of LieHighestWeightPartII, SpinRepresentations and ClassicalGroups; the exceptional-algebra constructions and reductive central characters remain owned by LieHighestWeight, the sl₂-filtration comparisons by Part II, spin representations by SpinRepresentations, and rational classical-group characters by ClassicalGroups. No changed object introduces another owner; the overlap results report no dropped cited id and clean merges with #6810 and #6892.

Source independence: changed passages only; 0 changed roadmap passages and 0 new source comparisons. The revised description uses library and section pointers, with no source prose or reused material. No layer was added, removed or reordered since `ff00df2`, so the earlier arrangement check stands.

Research link: Layer 8 builds the exceptional Lie algebras from composition and Albert algebras: the Freudenthal–Tits magic square (Landsberg–Manivel 1999, §1.1), the ℤ/3-graded model of E₈ (Garibaldi 2016, Example 4.4) and the compact forms (Baez 2001, Theorems 4–7); TangentialBordism §§9.1–9.2 uses them for the Cayley plane. Rests on the README and the sources read.

Scope: mainstream mathematics — highest-weight theory of Lie algebras (math.RT). The change adds no target of its own; §9.4 arrives from `main`. Stembridge, Electron. J. Combin. 9 (2002) verified from the journal's host; Baez, Garibaldi, Landsberg–Manivel and Etingof read as arXiv texts; Humphreys, Bourbaki and Goodman–Wallach (Springer) not opened. No cited work is by the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint classifications: the head conflicts with the branch it merges into, so no merged-tree fingerprint report could be made; the kinds in `goals/fingerprint-changes/section-remaining-layers.toml` were not inferred or checked.
- HumphreysIntroLieAlgebras, BourbakiLie78 and GoodmanWallachSymmetry remain settled as uncertified; their unchanged locators were not reopened.

## Source issues

- none

## For the human reviewers

- none
