# Review of LieHighestWeight (pull request #4629 at 84b73bd)
Folder: `TauCetiRoadmap/RepresentationTheory/LieHighestWeight/`
**Verdict:** accepted

**Summary.** Accepted with no finding in this incremental re-review of four changed lines, both of which arrive from `main` through the merge and are correct at the pin: the file pointer for `Subalgebra.centerAlgebra` now names the file that declares it, and the sentence separating the Rees carrier from GroebnerGeometry Layer 4 is gone with nothing left citing that roadmap. Two earlier small corrections and one format note remain, none blocking; the two corrections concern text this pull request did not write. The fingerprint classifications could not be verified; nothing is left for a human to decide.

## C01 — Untouched text: README §8.5 and the Suggested.lean docstring omit the pinned compact Albert carrier

The module docstring of `TauCetiRoadmap/RepresentationTheory/LieHighestWeight/Suggested.lean`, lines 47–49, says the formally real Albert algebra and the compact form of F₄ lack an Albert carrier over the division octonions. The pin declares the structure `TauCeti.CompactAlbertAlgebra` in `TauCeti/Algebra/AlbertAlgebra/Compact.lean`, with its `IsCommJordan` instance in `TauCeti/Algebra/AlbertAlgebra/Compact/Jordan.lean` and its determinant in `Compact/Determinant.lean`, so the stated obstacle is absent.

In a separate pull request, name these declarations beside the full statements of README §8.5, correct the docstring, and state the compact F₄ dimension and negative-definite Killing-form headline on this carrier.

## C02 — Untouched text: nine README source citations use private extraction line numbers

In `TauCetiRoadmap/RepresentationTheory/LieHighestWeight/README.md`, lines 170, 171, 556, 1338, 1505, 1538, 1874, 1884 and 2088 give a line number of a text extraction beside the published locator (for instance “Theorem 11.18, p. 65 (line 2597)”). A reader holding the source cannot resolve those numbers. In a separate pull request, remove the parenthetical line numbers and keep the adjacent theorem, equation, section and printed-page locators.

## N01 — The library names in §8.6's Needs paragraph could identify declarations precisely

In `TauCetiRoadmap/RepresentationTheory/LieHighestWeight/README.md`, lines 1966–1968, `TauCeti.E6Minuscule` and `TauCeti.E7Minuscule` are namespaces; the declarations meant are their `serreRepresentation` (`TauCeti/Algebra/Lie/E6/Minuscule/Basic.lean`, `E7/Minuscule/Basic.lean`), and the exterior power is `ExteriorAlgebra.exteriorPower`. Naming these would make the pointers searchable.

## Previous findings

The review of `5ec944d` had no R-numbered findings. Its other remarks:

- C01 — not repaired: the docstring still says the compact F₄ headline lacks its Albert carrier; text not written by this pull request, carried as C01.
- C02 — not repaired: the nine extraction-line citations remain (now at lines 170–2088, shifted by two after the removed sentence); carried as C02.
- N01 — not repaired: §8.6 still gives the two namespace names and the unqualified exterior-power name; carried as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §3.1 central-finiteness remark (cites the changed pointer to `Subalgebra.centerAlgebra`) | abelian line L=Kx, R=K[x²]≤Z(U(L))=K[x]; degree-0 relation | x satisfies monic t²−x² over R; U(L)=R·1⊕R·x, rank 2, finite. Degree 0 reads 1=0, excluded as stated | holds; pointer resolves to `Center/Basic.lean`, instance `centerAlgebra : Algebra (center R A) A` | none |
| §3.1 Rees family, acceptance cases after the removed sentence | abelian L; sl₂ element j(h)²+2ħj(h)+4j(f)j(e) | abelian: every fibre S(L). sl₂: [e,h²]=−4ħhe+4ħ²e, [e,2ħh]=−4ħ²e, [e,4fe]=4ħhe, sum 0; symbol h²+4ef, {e,h²+4ef}=−4eh+4eh=0 | central on both sides; no statement depended on the removed sentence | none |

The rows for untouched statements stand as in the previous review, of `5ec944d`.

- Changed passages: 2 (README lines 443 and the paragraph ending at line 582); both are `main`'s text brought in by the merge (the folder's difference against `main` is the same 78 lines as against the merge base `47be388`, and neither hunk is in it).
- Library declarations opened at the pin: 4 (`Subalgebra.centerAlgebra` in `TauCeti/Algebra/Subalgebra/Center/Basic.lean`; `moduleFinite_of_isIntegral_of_span_eq_top` and `span_range_bounded_orderedPowerProducts_eq_top` in `TauCeti/Algebra/Lie/UniversalEnveloping/PBW/Finite.lean`; `TauCeti.CompactAlbertAlgebra`). `TauCeti/Algebra/Subalgebra/Center.lean` no longer exists at the pin, so the new pointer is the right one.
- Cross-roadmap citations: the removed sentence was the README's only mention of GroebnerGeometry; no Needs line, Dependencies paragraph or contract names it at this head, and GroebnerGeometry on `main` does not cite this roadmap. No changed section cites another roadmap, so no citation table is owed.
- Sources: 0 new or changed locators; none of the seeded targets falls in a changed passage.
- Automatic checks: all passed, including the targeted build, the dependency check, the section check and the supplier-gap check. Rerun here: `depcheck: 169 roadmaps, 1163 edges, 0 problem(s)`; `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`; direct elaboration of `Suggested.lean` gives 15 `sorry` warnings and no error.
- Record: against the merge base, 6 section headings added, 0 removed, no layer removed or retitled, no Lean declaration changed. The family `metadata.toml` has `core = true`.
- Pull request text: the title and the LieHighestWeight entry (“8 → 6”) match the head; “91 READMEs and 15 `Suggested.lean` files and the classification file” recounted as 91, 15 and 1 of 107 changed paths; the only path outside `TauCetiRoadmap/` is the classification record.
- Filed text: none found.

Overlap check: read the scopes of LieHighestWeightPartII, SpinRepresentations and ClassicalGroups; nothing shared is changed: the exceptional-algebra constructions and reductive central characters stay with LieHighestWeight, the sl₂-filtration comparisons with Part II, spin representations with SpinRepresentations, rational classical-group characters with ClassicalGroups. No cited id is dropped by an open pull request; the two other open pull requests that change this folder merge cleanly with this head.

Source independence: changed passages only; 2 changed passages compared with 0 sources (a library file path and a removed sentence, no source prose); no layer added, removed or reordered, so the earlier arrangement check stands.

Research link: Layer 8 builds the exceptional Lie algebras from composition and Albert algebras: the Freudenthal–Tits magic square (Landsberg–Manivel 1999, §1.1), the ℤ/3-graded model of E₈ (Garibaldi 2016, Example 4.4) and the compact forms (Baez 2001, Theorems 4–7); TangentialBordism §§9.1–9.2 uses them for the Cayley plane. Rests on the README and the sources read.

Scope: mainstream mathematics — highest-weight theory of Lie algebras (math.RT). The change adds no target of its own; §9.4 arrives from `main`. Stembridge, Electron. J. Combin. 9 (2002) verified from the journal's host; Baez, Garibaldi, Landsberg–Manivel and Etingof read as arXiv texts; Humphreys, Bourbaki and Goodman–Wallach (Springer) not opened. No cited work is by the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint classifications: no fingerprint report could be made at this head, so the kinds in `goals/fingerprint-changes/section-remaining-layers.toml` were neither inferred nor checked.
- HumphreysIntroLieAlgebras, BourbakiLie78 and GoodmanWallachSymmetry remain settled as uncertified; their unchanged locators were not reopened.

## Source issues

- none

## For the human reviewers

- none
