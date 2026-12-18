# Review of AutomorphicGaloisRepresentations (pull request #4629 at 7bbc75a)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `d6ad8f0` (0 lines), and this round reads the pull request's title and description, as they stand now, against the folder's change from main. Accepted: every clause of the description's entry for this roadmap holds at this head. No finding, no small correction and no format note. One ownership question in untouched text stays with the human reviewers.

## Previous findings

The previous review, of `d6ad8f0`, had no finding (no R-numbered point), no small correction and no format note; there is nothing to account for.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §7.1 character twist and convention adapter, citing AutomorphicGaloisRepresentationsPartII §§AG2.0.4 and AG2.0.15 (citations the description names) | system of `Δ`, labels `{11,0}`, geometric polynomial at 2 `P = X²+24X+2¹¹`; tensor with the system of `‖·‖` (`a = −1`, geometric Frobenius value `1/2`) | twist: `X²+12X+2⁹`, labels `{10,−1}`, root modulus `2^{9/2}`; adapter `X²P(1/X)/P(0) = X²+(3/256)X+2⁻¹¹`, root sum `−24/2¹¹`, product `2⁻¹¹` | agrees with §AG2.0.4 (`r(‖·‖) = ε_l`, HT `{−1}`) and with §AG2.0.15's polynomial and Hodge formulas | none |
| Description, "§§0.1, 0.4, 0.6, 1.5a, 3.13, 4.7 and 7.1, the source line of §7.1, Layer 7's Dependencies, a scope paragraph and a supplier contract" against the diff from the merge base `05dde72` | each `+` line of the 36-line diff, located by the heading above it | §0.1 (P.2), §0.4 (P.2), §0.6 (P.2, 0.4), §1.5a (P.2), §3.13 (0.4), §4.7 (P.5, P.2), §7.1 source line (P.4) and *Needs:* (P.4, 0.4, 0.15), Layer 7 Dependencies (P.4, 0.4, 0.15), Scope and ownership (P.4), period supplier contract (P.2) | the description's places and ids equal the diff's | none |
| Description, "its other citations … stay layer citations" | every line citing the supplier's layers without a section id | *Needs:* of §§3.10, 3.11, 3.12, 3.14, 3.15, 3.16, 4.5, 4.8, 4.9, 4.13 cite AG2.P or AG2.0; "From AutomorphicGaloisRepresentationsPartII" names three section titles under AG2.0 and AG2.P | as the description says | none |
| Description, the two corrected passages | §0.6 source line; the library contract's first sentence; the docstring | "§2.3.1 pp. 247–249, §2.3.2 pp. 249–250"; "The baseline is the pinned Mathlib and Tau Ceti."; docstring ends "statable there."; no commit hash in either file | as the description says | none |
| `fixedSquarefreeForm_ordinary_density_one` (§7.7; untouched) | elaboration at the pins | exit 0; the only warning is `declaration uses sorry` at line 88 | unchanged | none |

The rows for untouched statements stand as in the previous review, of `d6ad8f0`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.1 | AutomorphicGaloisRepresentationsPartII §AG2.P.4 | yes, main | `Weak`, `Strict` and their preservation under the raw operations | untouched since `d6ad8f0` |
| §7.1 | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes, main | the `l`-adic character of an algebraic Hecke character, its Hodge–Tate numbers and weight | untouched since `d6ad8f0` |
| §7.1 | AutomorphicGaloisRepresentationsPartII §AG2.0.15 | yes, main | preservation of `Weak` and `Strict` under tensor with an algebraic-character system; its *Needs:* are §AG2.P.4 and §AG2.0.4 | untouched since `d6ad8f0` |
| §4.7 | AutomorphicGaloisRepresentationsPartII §AG2.P.5, §AG2.P.2 | yes, main | independent classical and Hilbert members; finite-coefficient periods | untouched since `d6ad8f0` |

- Change since `d6ad8f0`: 0 lines in the folder; no statement, *Needs:* item or Lean declaration changed.
- Pull request text: the title and this roadmap's entry were read against the 36-line diff from the merge base `05dde72` (17 insertions, 19 deletions; no heading and no Lean declaration added or removed; 8 layers before and after). "No layer is divided" holds; the entry says the roadmap is revised, which citations change and which two passages are corrected. The merge base and the count of 91 changed READMEs that the description names are the ones computed here. "AutomorphicGaloisRepresentationsPartII: no longer added here" holds: that folder at this head equals main's.
- Cross-roadmap citations resolved: 5 section ids (AG2.P.2, AG2.P.4, AG2.P.5, AG2.0.4, AG2.0.15), each a heading of that README on main with the title this README quotes.
- Source locators: none newly checked; no source line changed since `d6ad8f0` and none of the fifteen seeded targets lies in a changed passage.
- Library: no declaration is newly cited.
- Dependency check: `depcheck: 43 roadmaps, 169 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed (one note of form on `import Mathlib`). `lake env lean` on `Suggested.lean`: exit 0, the only warning `declaration uses sorry`.
- The pull request changes only `README.md` and `Suggested.lean` files under `TauCetiRoadmap/`. The three files changed outside this folder since `d6ad8f0` (DiamondsAndVStacksPartII, EllipticCurveModularity) belong to folders with reviews of their own and are not cited by the changed passages here. The padding probe and the downstream-use check were not repeated: no statement and no Lean declaration changed.

Overlap check: read QuaternionicModularForms, PadicFamilies and ClassicalSerreModularity (on main), as in the previous review; the folder did not change, so nothing new is shared. In untouched text, §§0.2a–0.2f here and QuaternionicModularForms both state the analytic quaternionic forms, the compact `U_p` and classicality (last section). Of the two other open pull requests that touch this pull request's folders, one merges cleanly and one conflicts in other folders' files, not in this one; the ids two pull requests both add (IgusaVarietiesAndTorsionConcentrationPartII §§9.7, 11.10, 11.11; ReductiveGroups §3A.8) are not cited by this README.

Source independence: changed passages only: none changed since `d6ad8f0`, so 0 passages compared with 0 sources. Largest share by count of mentions, as in the previous reviews: Carayol (91; Skinner 66). The arrangement was not compared, because no layer is added, removed or reordered.

Research link: the roadmap's targets are the Galois representations of modular and Hilbert modular forms and their local properties: Deligne–Serre 1974 (weight one), Carayol 1986 (existence, compatibility away from ℓ), Scholl 1990 (motives), Saito 1997/2009 and Kisin 2008 (compatibility at ℓ), Skinner 2009 (remaining cases). Rests on the README's summary and sources and on Skinner's text.

Scope: mainstream mathematics — number theory; headlines in Deligne–Serre (Ann. Sci. ÉNS 7, 1974) and Carayol (Ann. Sci. ÉNS 19, 1986), read from the Numdam title pages; Kisin (J. Amer. Math. Soc. 21, 2008), from the AMS file; Skinner (Documenta Math. 14, 2009), from its EMS Press address. No cited author is the pull request's author; `Suggested.lean` is stated on Tau Ceti's newforms.

## Not verifiable

- Kisin, Proposition 5.14 and Corollary 5.15 (§0.4, untouched Sources line): the author's file at the cited address is a DVI the sources service does not read; as in the previous reviews.
- The description's tree-wide counts of the section checker (CYCLE, UNRESOLVED, HELD, NO-NEEDS, UNSECTIONED, SLUG) were not recomputed; they state nothing about this folder.
- The description as quoted for this review is cut partway through its list of folders; the entries after the cut were not read. The entry for this roadmap lies before the cut.

## Source issues

- none

## For the human reviewers

- Ownership, untouched text: README §§0.2a–0.2f and QuaternionicModularForms (on main) state the same analytic quaternionic forms, compact `U_p`, Fredholm series and classicality; that roadmap's consumer list names this roadmap's §0.3. This change touches neither.
