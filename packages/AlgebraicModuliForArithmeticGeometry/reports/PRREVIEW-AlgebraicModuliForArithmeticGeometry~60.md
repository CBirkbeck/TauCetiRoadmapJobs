# Review of AlgebraicModuliForArithmeticGeometry (pull request #6706 at e8bfcaf)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since the review of `08fe44f`, so this round read the pull request's title and description against the head and against the folder's change from `main`, and reran the automatic checks and the elaboration. Accepted: no finding, no small correction and no format note. Every sentence of the title and description that concerns this roadmap agrees with the head. The two findings on the proof routes of §§7.10.6 and 8.4 are deferred and stand; nothing is left for a human to decide.

## Deferred findings

- D01 — stands
- D02 — stands

## Previous findings

- R01 — not repaired: deferred (D01)
- R02 — not repaired: deferred (D02)

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §9.12 division theorem (cited by the description and the `Suggested.lean` note) | ℙ¹, J = O, L = O(1), s = x, y; (k, ℓ, a) = (1, 2, 3), (1, 2, 2), (2, 3, 4) | min(m+k−1, n+k) = 2, 2, 3. (1,2,3): source 2·h⁰(O) = 2, target h⁰(O(1)) = 2, onto. (1,2,2): source 0, target 1, A − 2D not big. (2,3,4): 3·h⁰(O) = 3 onto h⁰(O(2)) = 3 | holds; bigness needed | none |
| Description: "(3)" sections, "corrects five existing *Needs:* lines in §§5.1 and 9.10" | diff of the folder against the merge base | headings added: §§7.10.6, 8.4, 9.12, none removed; existing *Needs:* lines changed: 1 in §5.1, 4 in §9.10 | true | none |
| Title and description: "45 sections in eight roadmaps", "18 files", "six `Suggested.lean` files" | headings added per folder; files changed against `main` | 31 + 3 + 3 + 2 + 2 + 2 + 1 + 1 = 45 in 8 roadmaps; 18 files; 6 Lean files | true | none |
| Description: Part II "§§2.1, 2.5 and 4.7 cite … §§7.10.6 and 8.4" | Part II README at this head | *Needs:* of §2.1 and §2.5 list §7.10.6; *Needs:* of §4.7 lists §§2.1 and 8.4 | true | none |
| Description, repairs bullet for this roadmap | README at this head; the README of #3027 at its head | §8.4 *Needs:* has SchemeAndStackFoundations §1.14a, §9.12 *Needs:* has §1.6 and §2.18, contract names `LineBundleClass.IsNef` with its file and no commit; #3027's text names a Tau Ceti commit there | true | none |

The rows for the other statements stand as in the previous review, of `08fe44f`: the folder is byte-identical to that head.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Downstream consumers | AlgebraicModuliForArithmeticGeometryPartII §§2.1, 2.5 | yes (this head) | yes | Murre–Oort Picard scheme and finite type of `Pic^τ`; both cite §7.10.6 |
| Downstream consumers | AlgebraicModuliForArithmeticGeometryPartII §4.7 | yes (this head) | yes | descent of curves of negative self-intersection; cites §8.4 |

- Source locators: none changed. Reread at their locators for the row above: ein_lazarsfeld_nullstellensatz Proposition 1.2 (line 461) and kleiman_picard Theorem 4.18.5 (line 1672).
- Library declarations: none changed; no Lean declaration is added, removed or restated against the merge base (the change to `Suggested.lean` is its module docstring).
- Cross-roadmap citations resolved: the three Part II sections above, at this head, whose README changed since `08fe44f` and still cites §§7.10.6 and 8.4.
- Automatic checks: all passed on this head. Elaboration of `Suggested.lean`: exit 0, five `sorry` warnings and nothing else.
- Dependency check output: `depcheck: 41 roadmaps, 138 edges, 0 problem(s)`.
- Record: against the merge base no heading, layer or item is removed or retitled; three headings are added. No file outside the pull request's own folders changes.
- Overlap: #3027 adds the same §§7.10.6, 8.4 and 9.12 (this pull request is a part of it, and the description says #3027 no longer carries these files once `main` is merged there); #4856 conflicts in this README, and the description's shared-folder paragraph states that the second to merge is rebased on the first; #5417 merges cleanly.
- Seeded sample: no sampled target lies in changed text (there is none).

Overlap check: read SchemeAndStackFoundations, FunctorOfPoints, FunctionFieldArithmeticPartII, ResolutionOfSingularitiesCharacteristicZero; SchemeAndStackFoundations §4.14 owns projective Hilbert and Quot schemes, this roadmap owns the algebraic-space Hilbert functor (§8.4), relative Picard representability (§7.10.6) and the global division theorem (§9.12); nothing else shared.

Source independence: changed passages only; the folder has no changed passage since `08fe44f`, so no passage was compared this round (the previous review compared 10 passages with 4 sources, none shared); no layer is added, removed or reordered, so the arrangement was not compared.

Research link: §9.12 is the global division theorem of Ein–Lazarsfeld (1999), behind their geometric effective Nullstellensatz; §7.10.6 is Grothendieck–Raynaud relative representability, used for existence of Picard schemes (Kleiman 2005, Theorem 4.18.5); §8.4 is the Hilbert space of Stacks, Proposition 99.9.4. Rests on the README's citations and the sources read.

Scope: mainstream mathematics — algebraic geometry; the three added sections state Ein–Lazarsfeld, Inventiones Mathematicae 137 (1999), 427–448 (venue verified at Crossref), Kleiman's Theorem 4.18.5 (2005; text read, venue as the README gives it) and Stacks Proposition 99.9.4 (text read); no cited author is the pull request's author.

## Not verifiable

- Lazarsfeld 2004, *Positivity in Algebraic Geometry II*, §9.6, cited in §9.12: recorded as uncertified (paywalled); §9.12 was checked against Ein–Lazarsfeld 1999 instead.
- The publication venue of Kleiman's *The Picard scheme* was not read at a publisher's page; the text itself was read.

## Source issues

- none

## For the human reviewers

- none
