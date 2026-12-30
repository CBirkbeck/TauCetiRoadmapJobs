# Review of ClassicalGroups (pull request #4629 at 84b73bd)
Folder: `TauCetiRoadmap/RepresentationTheory/ClassicalGroups/`
**Verdict:** accepted

**Summary.** An incremental re-review of 4 changed lines since `5ec944d`. The change is two lines of the module docstring of `Suggested.lean`, which a merge of `main` brought in; it is not this pull request's text, the declaration it names exists at the pin, and the file elaborates. The pull request's own change to the folder is still the division of Layer 6A into six sections, and its title and description agree with this head, the counts included. Accepted, with no finding; one small correction and two format notes of the previous review are not taken up and are written again, none blocking. Nothing is left for a human to decide.

## C01 — In the *Needs:* paragraph of §6A.6 (README line 1890), "SemisimpleAlgebras Layers 1/3" is read as Layer 1 alone, so the density theorem the section uses is not among its recorded needs.

§6A.6 proves the external restriction to `H_det` irreducible by Burnside's density theorem, which is SemisimpleAlgebras Layer 3 (§3.1, Density). The repository's citation reader takes one supplier citation from line 1890, SemisimpleAlgebras Layer 1; with "SemisimpleAlgebras Layers 1 and 3" it takes both. The words are `main`'s, but this pull request made §6A.6 a section that is scheduled alone and wrote the opening of this paragraph, so the section would be scheduled without its density input. Writing "SemisimpleAlgebras Layers 1 and 3" repairs it.

## N01 — The *Needs:* line of §6A.2 (line 1678) writes `SpecialLinearGroup.diagonal_transvection_induction'` without its namespace.

The Mathlib name is `Matrix.SpecialLinearGroup.diagonal_transvection_induction'` (`Mathlib/LinearAlgebra/Matrix/SpecialLinearGroup.lean`).

## N02 — Three bold labels no longer fit the headings above them.

The labels opening §6A.1 (line 1619) and §6A.6 (line 1835) repeat their new headings word for word, and the label opening §6A.4, "Category and complete classification" (line 1721), names a classification that now stands in §6A.5. The two repeated labels could go and the third could read "The analytic category".

## Previous findings

- The previous review, of `5ec944d`, had no finding (no R-numbered remark). Its C01 — not repaired: line 1890 still reads "and SemisimpleAlgebras Layers 1/3 on the actual two module carriers"; written again as C01. Its N01 and N02 — not taken up: lines 1678, 1619, 1721 and 1835 are unchanged; written again.

## Verified sound

| Statement | Instances tried | Values computed (left / right) | Result | Change |
|---|---|---|---|---|
| `Suggested.lean` docstring: Tau Ceti's plethysm with an element of a pre-λ ring is `TauCeti.SymmetricFunction.plethysm` (cited by §4.4's plethystic form) | the declaration at the pin; `h₂[h₂]` in one variable `t` against `Sym²(Sym²ℂ)` | pin: `plethysm (g : B) : SymmetricFunction R →ₐ[R] B`, `eₙ ↦ λⁿ(g)`, in `TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Plethysm/Basic.lean` / `h₂(t²) = t⁴`; torus character of `Sym²(Sym²ℂ)`: `t⁴` | true | none |
| Description: "RepresentationTheory/ClassicalGroups: 6A → 6" | headings `### 6A.n`, head and merge base `47be388` | head: 6 / merge base: 0; folder diff against the merge base: README only, 28 added and 10 removed lines | agrees | none |
| Description: 2470 fingerprints in 86 roadmaps, 2422 editorial and 48 strengthened | the pull request's record file | 85 roadmap entries, `sections` summing to 2422, all editorial (ClassicalGroups: 1) / 48 section entries, all strengthened, in 1 further roadmap; 2422 + 48 = 2470 | agrees | none |
| Description: "changes 91 READMEs and 15 `Suggested.lean` files and adds the classification file" | changed paths against `main` | 91 / 15 / 1 other path, the record file; 107 in all | agrees | none |
| §6A.6 *Needs:* "SemisimpleAlgebras Layers 1/3" (C01) | line 1890 at this head | unchanged since `5ec944d`, where the reader gave Layer 1 only against Layers 1 and 3 for the trial wording | edge to Layer 3 not read | C01 |

The rows of the earlier reviews for the statements and Checks of §§6A.1–6A.6 stand as in the previous review, of `5ec944d`: the README has not changed since.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6A.6 | SemisimpleAlgebras Layers 1/3 | yes, on main (§1.1 Schur's lemma, §3.1 Density) | yes | Layer 3 edge not read: C01 |

- Folder against `5ec944d`: 4 changed lines, both in the module docstring of `Suggested.lean`; the file equals `main`'s, so the lines are `main`'s and not this pull request's. No declaration changed.
- Automatic checks: all passed. Dependency check: `depcheck: 169 roadmaps, 1164 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: 25 `declaration uses sorry` warnings, nothing else.
- Library declarations opened at the pin: 1, `TauCeti.SymmetricFunction.plethysm`.
- Cross-roadmap citations resolved: 1 (table); the citation tool lists none of the README's as found nowhere.
- Source locators checked: 0: the change touches no README passage, so none of the seeded sample falls in it, and the README flags no locator as unverified.
- Changes outside the folders named as the pull request's own: only its fingerprint-change record. `metadata.toml` of the family has `core = true`. This head merges with `main` without conflict.
- Filed text: none found.

Overlap check: read SchurWeyl, LieHighestWeight, TensorProductCombinatorics; only TensorProductCombinatorics shares objects with Layer 6A: the diagonal-overgroup classification and restrictions are owned here and consumed by its §2.7. Of the three other open pull requests that change this roadmap, one merges cleanly with this head and two conflict in other folders only; the description's merge-order block names both.

Source independence: changed passages only; 1 passage compared (the docstring sentence, which names a library declaration and has no source); no layer added, removed or reordered, so contents not compared; largest share of the README's locators: Molev (2002); independent.

Research link: Layer 6A supplies the subgroup and restriction comparison that TensorProductCombinatorics §2.7 combines with hive counts; the Gelfand–Tsetlin layers state the bases surveyed by Molev (2002). Rests on the README's References and on TensorProductCombinatorics' README.

Scope: mainstream mathematics — the change adds no target and no source (a division of one layer into sections). The roadmap's headlines are the classical highest-weight, character and branching theorems of Fulton–Harris (Springer GTM 129, 1991) and Molev's survey (Handbook of Algebra, Elsevier; the arXiv copy read says so); venues as the README's References give them, Molev's from its first page.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds given in the pull request's fingerprint-change record: no fingerprint report could be made for this head, so the kinds were not compared; only the record's counts were added up.
- The description's count of thirty-nine divided layers: its list can be counted in more than one way, so it was neither confirmed nor refuted; it does not bear on this folder.

## Source issues

- none

## For the human reviewers

- none
