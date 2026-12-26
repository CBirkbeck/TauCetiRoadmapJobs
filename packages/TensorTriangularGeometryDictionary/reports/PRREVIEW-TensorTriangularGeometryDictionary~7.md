# Review of TensorTriangularGeometryDictionary (pull request #9149 at c69d47b)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 3 lines changed since `c66ed45`, together with a check of the pull request's title and description against this head. The one change is the repair of the earlier small correction: the last sentence of the new Check of 3.1 now says that the symmetry is read through the structure maps as in (i), and with that reading its value q is right (computed again below). There is no finding and no small correction; one format note on text the pull request does not touch remains, not blocking. Nothing new is left for a human beyond the existing dependence on another author's open roadmap.

## N01 — Untouched text: README 8.1(v) states the Koszul vanishing criterion for one element and uses it for an ideal

At lines 1168–1170, "Hom*(c//r, z) and Hom*(c, z//r) both vanish exactly when r acts invertibly on Hom*(c, z)" is stated for one element r and then used for z//a with a finitely generated. The words "by induction on the generators of a" would say how. The pull request does not touch this text; it is for a separate pull request.

## Previous findings

- The previous review, of `c66ed45`, had no finding (no R01).
- Its C01 (the last sentence of the new Check of 3.1) — repaired: "while the symmetry φ(1, 0) ⊗ φ(0, 1) → φ(0, 1) ⊗ φ(1, 0), read through the structure maps as in (i), acts by q." The repair introduces no new problem.
- Its N01 (untouched text, 8.1(v)) — not repaired, and not asked of this pull request: lines 1168–1170 are as quoted above. It is N01 above.

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Check of 3.1, last sentence: the symmetry φ(1,0) ⊗ φ(0,1) → φ(0,1) ⊗ φ(1,0), read through the structure maps, acts by q | μ((a,b),(c,d)) = q^(bc); m = (1,0), n = (0,1); q = 1, −1, 2 | μ_(n,m) ∘ β ∘ μ_(m,n)⁻¹ = q^(1·1)·1·q^(−0·0) = q; unread, on k ⊗ k, β = 1 | holds with the stated reading | none |
| Same Check against 3.1(i): ε_φ(m, n) is the scalar of φ(n) ⊗ φ(m) → φ(m) ⊗ φ(n) through μ | same family and degrees | μ_(m,n) ∘ β ∘ μ_(n,m)⁻¹ = 1·1·q⁻¹ = q⁻¹; x·y = q⁰ = 1, y·x = q¹ = q; ε_φ·(y·x) = q⁻¹·q = 1 = x·y | Check and (i) agree; q⁻¹ ≠ q unless q² = 1 | none |

The rows for the statements this change does not touch stand as in the previous review, of `c66ed45`.

No changed section adds or changes a citation of another roadmap; the two citations of 3.1 are as in the previous review:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.1 | LocalizationOfDGCategories §0.3 | yes, at the head of its open pull request; not on main | yes: the graded centre of a triangulated category acting on graded Hom modules | used by 3.1(iii), untouched by this change |
| 3.1 | HopfologicalAlgebra §2.2 | yes, on main | yes: the stable module category with its tensor product | used by a Check, untouched |

- Change read: one sentence of one Check of 3.1 (README lines 548–549); no statement, heading, `*Needs:*` line, source locator or Lean declaration changes. The seeded sample meets the change only in 3.1, whose locators were read in the previous review and are untouched.
- Automatic checks, run again at this head: `depcheck: 151 roadmaps, 786 edges, 0 problem(s)`; `sections: 0 finding(s) against 175337ab88ad (CYCLE, UNRESOLVED and HELD block)`; `Suggested.lean` (unchanged) elaborates with four `sorry` warnings and nothing else. Every automatic check of the worker passed.
- Fingerprints: the record classifies §3.1 as `strengthened`, and the check reads it so (`fc3261720cd7` → `015926471b99`); right, since against the base ε_φ is replaced by its inverse and the product becomes part of the statement. The record's note describes the change truly.
- Outside the folder the pull request changes only its own fingerprint record; `metadata.toml` keeps `core = true`; no layer, item or heading is removed or renumbered against the merge base.
- The pull request's text: the title and each sentence of the description's prose were read against the diff from the merge base (20 lines, README only, §3.1 only). They agree: a correction of a roadmap on main, one section, the product stated, item (i) with the opposite symmetry, the new Check quoted with the words "read through the structure maps as in (i)", `Suggested.lean` untouched, §3.1 `strengthened`, no section or supplier added or dropped.
- Filed text: none found.

Overlap check: read LocalizationOfDGCategories (open), TriangulatedGenerationAndDecompositionsDictionary (open), ChromaticHomotopyTheory and GeneralAlgebraicKTheoryPartII (main); nothing shared. The two other open pull requests that change this roadmap merge cleanly with this one.
Source independence: changed passages only; 1 passage (the last sentence of the new Check of 3.1) compared with 1 source, Balmer2010 (Notation 3.1, Def 3.2, Prop 3.3), none shared: the example is the roadmap's own; largest share Balmer2010, as in the full reviews; no layer added, removed or reordered, so the arrangement was not compared again.
Research link: §3.1's graded ring of a family of invertible objects is the twisted cohomology ring through which Balmer–Gallauer 2025 (Def 12.16, Prop 13.4) compute the spectrum of permutation modules, and it carries Balmer 2010's graded comparison map (Def 5.1, Thm 5.3). This rests on the README's Downstream consumers and on those two sources.
Scope: mainstream mathematics — tensor-triangular geometry. The corrected §3.1 rests on Balmer, J. Reine Angew. Math. 588 (2005) and Algebr. Geom. Topol. 10 (2010), and on Dell'Ambrogio–Stevenson, Appl. Categ. Structures 22 (2014). The venues were read in the bibliographies of the cached Balmer2010, DellAmbrogioStevenson2014, BalmerFavi2011 and later papers. The change is a correction and adds no target.

## Not verifiable

- The description's statement about the library's `braidingSign` concerns a Tau Ceti commit later than the pin; it was not opened in this round.
- LocalizationOfDGCategories §0.3 was read at the head of another author's open pull request and can change before it merges.
- The jobs-board triage the description cites was not checked.

## Source issues

- none

## For the human reviewers

- 3.1(iii), and through it 8.1 and a Check of 4.1, cite LocalizationOfDGCategories §0.3, a roadmap that exists only in another author's open pull request; the description lists it as merging first. This is as on `main` and is not changed here.
