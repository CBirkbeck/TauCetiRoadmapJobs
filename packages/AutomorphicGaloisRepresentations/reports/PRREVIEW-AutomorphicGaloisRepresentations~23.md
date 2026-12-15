# Review of AutomorphicGaloisRepresentations (pull request #4629 at 2722446)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `279a23c`, and this round reads the pull request's title and description against the folder's change from main. Accepted. The description's entry for this roadmap now records the two corrections the previous review asked it to mention, and every clause of the entry holds at this head. No finding, no small correction and no format note. One ownership question in untouched text stays with the human reviewers.

## Previous findings

The previous review, of `279a23c`, had no finding (no R-numbered point); its one small correction is accounted for here.

- C01 (previous) — repaired: the entry now ends "Two passages are also corrected: §0.6's source line gives Skinner §2.3.1 as pp. 247–249 and §2.3.2 as pp. 249–250, and the contract for Mathlib and Tau Ceti and the docstring of `Suggested.lean` no longer name two superseded commits". Both hold at this head.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §7.1 character twists, citing AutomorphicGaloisRepresentationsPartII §AG2.0.15 (a citation the description names) | rank `n` system tensored with a rank-one algebraic-character system; `n = 2`, labels `{0, k−1}`, character label `m` | rank `n·1 = n`; labels `{m, m+k−1}`; good polynomial roots `α, β ↦ χ(Frob)α, χ(Frob)β`, constant term nonzero | §AG2.0.15 states preservation of `Weak` and `Strict` under exactly this tensor, with the polynomial and Hodge formulas | none |
| Description, "§§AG2.P.2, AG2.P.4, AG2.P.5, AG2.0.4 and AG2.0.15" against the diff from the merge base `72435ad` | each `+` line of the 36-line diff, located by its section | §0.1 (P.2), §0.4 (P.2), §0.6 (P.2, 0.4), §1.5a (P.2), §3.13 (0.4), §4.7 (P.5, P.2), §7.1 source line (P.4) and *Needs:* (P.4, 0.4, 0.15), Layer 7 Dependencies (P.4, 0.4, 0.15), Scope and ownership (P.4), period supplier contract (P.2) | the description's list of places and of ids equals the diff's | none |
| Description, "its other citations … stay layer citations" | every line citing the supplier without a section id | *Needs:* of §§3.10, 3.11, 3.12, 3.14, 3.15, 3.16, 4.5, 4.8, 4.9, 4.13 cite AG2.P or AG2.0; "From AutomorphicGaloisRepresentationsPartII" names three section titles under AG2.0 and AG2.P | as the description says | none |
| Description, the two corrected passages | §0.6 source line; the library contract's first sentence; the docstring | "§2.3.1 pp. 247–249, §2.3.2 pp. 249–250"; "The baseline is the pinned Mathlib and Tau Ceti."; docstring ends "statable there." with no hash | as the description says | none |
| `fixedSquarefreeForm_ordinary_density_one` (§7.7; untouched) | elaboration at the pins | exit 0; the only warning is `declaration uses sorry` at line 88 | unchanged | none |

The rows for untouched statements stand as in the previous review, of `279a23c`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.1 | AutomorphicGaloisRepresentationsPartII §AG2.P.4 | yes, main | `Weak`, `Strict` and their preservation under the raw operations | untouched since `279a23c` |
| §7.1 | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes, main | the `l`-adic character of an algebraic Hecke character, its Hodge–Tate numbers and weight | untouched since `279a23c` |
| §7.1 | AutomorphicGaloisRepresentationsPartII §AG2.0.15 | yes, main | preservation of `Weak` and `Strict` under tensor with an algebraic-character system | untouched since `279a23c` |
| §4.7 | AutomorphicGaloisRepresentationsPartII §AG2.P.5, §AG2.P.2 | yes, main | independent classical and Hilbert members; finite-coefficient periods | untouched since `279a23c` |

- Change since `279a23c`: 0 lines in the folder; no statement, *Needs:* item or Lean declaration changed. The commits since then change other folders of the pull request only.
- Pull request text: the title and this roadmap's entry were read against the 36-line diff from the merge base (17 insertions, 19 deletions; no heading and no Lean declaration added or removed; 8 layers before and after). "No layer is divided" holds; the entry states the roadmap is revised, which citations change and which two passages are corrected. The entry "AutomorphicGaloisRepresentationsPartII: no longer added here" holds: the pull request changes no file of that folder, and the five cited ids are headings of its README on main.
- Cross-roadmap citations resolved: 5 section ids (AG2.P.2, AG2.P.4, AG2.P.5, AG2.0.4, AG2.0.15), each a heading on main with the title this README quotes.
- Source locators: none newly checked; no source line changed and none of the fifteen seeded targets lies in a changed passage.
- Library: no declaration is newly cited.
- Dependency check: `depcheck: 31 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed (one note of form on `import Mathlib`). `lake env lean` on `Suggested.lean`: exit 0, the only warning `declaration uses sorry`.
- The padding probe and the downstream-use check were not repeated: no statement and no Lean declaration changed. The pull request changes nothing outside `TauCetiRoadmap/`.

Overlap check: read QuaternionicModularForms, PadicFamilies and ClassicalSerreModularity (on main), as in the previous review; the folder did not change, so nothing new is shared. In untouched text, §§0.2a–0.2f here and QuaternionicModularForms both state the analytic quaternionic forms, the compact `U_P` and classicality (last section). Of the two other open pull requests that touch this pull request's folders, one merges cleanly and the other conflicts in other folders' files, not in this one; the id ReductiveGroups §3A.8, added by two pull requests, is not cited by this README.

Source independence: changed passages only: none changed since `279a23c`, so 0 passages compared with 0 sources. Largest share by count of mentions, as in the previous reviews: Carayol (91; Skinner 66). The arrangement was not compared, because no layer is added, removed or reordered.

Research link: the roadmap's targets are the Galois representations of modular and Hilbert modular forms and their local properties: Deligne–Serre 1974 (weight one), Carayol 1986 (existence, compatibility away from ℓ), Scholl 1990 (motives), Saito 1997/2009 and Kisin 2008 (compatibility at ℓ), Skinner 2009 (remaining cases). Rests on the README's summary and sources and on Skinner's text.

## Not verifiable

- Kisin, Proposition 5.14 and Corollary 5.15 (§0.4, untouched Sources line): the author's file at the cited address is a DVI the sources service does not read, and the published version is paywalled; as in the previous reviews.
- The description's tree-wide counts (48 unsectioned layers → 0; unresolved citations 3188 → 3142; 446 unresolved and 2 cycles after merging main) were not recomputed; they state nothing about this folder.
- The description as quoted for this review is cut partway through its list of folders; the entries after the cut were not read. The entry for this roadmap lies before the cut.

## Source issues

- none

## For the human reviewers

- Ownership, untouched text: README §§0.2a–0.2f and QuaternionicModularForms (on main) state the same analytic quaternionic forms, compact `U_p`, Fredholm series and classicality; that roadmap's consumer list names this roadmap's §0.3. This change touches neither.
