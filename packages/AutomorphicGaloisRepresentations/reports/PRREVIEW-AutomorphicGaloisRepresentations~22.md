# Review of AutomorphicGaloisRepresentations (pull request #4629 at 279a23c)

**Verdict:** accepted

**Summary.** An incremental re-review of the 60 lines changed since `6355df4`; accepted. The two small corrections of the previous review are repaired: §0.6's source line now gives Skinner's §2.3.1 as pp. 247–249 and §2.3.2 as pp. 249–250, which is what the printed pages show, and the superseded commit hashes are gone from the docstring of `Suggested.lean` and from the supplier contract for Mathlib and Tau Ceti. No finding; one small correction (the description does not mention these two repairs) and no format note; not blocking. One ownership question in untouched text stays with the human reviewers.

## C01 — The description's entry for this roadmap leaves out the two corrections this head makes

The entry reads "no layer is divided" and then lists only the citations of AutomorphicGaloisRepresentationsPartII that now name a section. Against main this head also changes §0.6's source line (Skinner §2.3.1 pp. 247–248 → 247–249, §2.3.2 pp. 248–250 → 249–250) and removes the Mathlib and Tau Ceti commit hashes from the first sentence under "From Mathlib and the pinned Tau Ceti library" (README line 3497) and from the module docstring of `Suggested.lean`. Other entries of the same description record such corrections ("Two passages are also corrected: …"). One sentence at the end of the entry would do: "Two passages are also corrected: §0.6's source line gives Skinner §2.3.1 as pp. 247–249 and §2.3.2 as pp. 249–250, and the supplier contract for the libraries and the docstring of `Suggested.lean` say "the pinned Mathlib and Tau Ceti" in place of two superseded commit hashes."

## Previous findings

The previous review, of `6355df4`, had no finding (no R-numbered point); its two small corrections are accounted for here.

- C01 (previous) — repaired: line 1109 reads "Skinner §2.3.1 pp. 247–249, §2.3.2 pp. 249–250 and §2.3.3 pp. 250–251". The repair introduces no new problem.
- C02 (previous) — repaired: the docstring reads "against the pinned Mathlib and Tau Ceti, those of its headline theorems that are statable there."; the contract (line 3497) reads "The baseline is the pinned Mathlib and Tau Ceti." No hash remains in either file.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.6 Sources, Skinner §§2.3.1–2.3.3 (changed line) | printed pages of the three headings and of the page each section ends on | §2.3.1 heading p. 247 (Skinner line 261), runs to p. 249; §2.3.2 heading p. 249 (line 361); §2.3.3 heading p. 250 (line 417), ends p. 251 before §2.4.1 (line 466) | README's ranges 247–249, 249–250, 250–251 agree | none |
| §0.6 Check, Satake roots of `Π=Sym²π⊗|·|⁻¹` (section of the changed line) | roots `α,β`, residue cardinality `q` | `Sym²`: `α²,αβ,β²`; twist by `|ϖ|⁻¹=q`: `qα²,qαβ,qβ²`, product `q³(αβ)³`; `Ad`: `α/β,1,β/α`, product 1 | agrees with the Check | none |
| §0.6 Check, labelled degrees | `a=−2, b=0` | `−a,−b,−(a+b)/2 = 2,0,1`; `Sym²{0,1} = {0,1,2}` | agree | none |
| Supplier contract, first sentence (changed) and docstring (changed) | the pins of `lake-manifest.json` | Mathlib `9a422c5`, Tau Ceti `f98bd9c`; the text names no hash; the file elaborates against these | true as written | none |
| `fixedSquarefreeForm_ordinary_density_one` (§7.7; statement untouched, docstring of its file changed) | elaboration at the pins | exit 0; the only warning is `declaration uses sorry` at line 88; elaborated type: `Squarefree N → f.χ = 1 → HasNaturalDensity (ordinaryGoodPrimes f) 1` | unchanged | none |

The rows for untouched statements stand as in the previous review, of `6355df4`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.6 | PELModuli §§M1.7, M1.13, M2.8, M2.9, M4.3, M5.5 | yes, main | headings match the six objects named in the parenthesis | untouched items; only the section's source line changed |
| §0.6 | EndoscopicTransferAndUnitaryTraceComparison §§13.1–13.4 | yes, main | unitary base change and cohomological transfer | untouched item |
| §0.6 | EtaleCohomologyFoundations §§F.4.0–F.4.6, F.5, F.6, F.7 | yes, main | adic coefficients, duality, purity | untouched item |
| §0.6 | AutomorphicGaloisRepresentationsPartII §AG2.P.2, §AG2.0.4 | yes, main | yes, as checked in the previous review | untouched item |
| §0.6 | GL2AutomorphicRepresentationsAndTransfer §R17.4.13 | yes, main | the Gelbart–Jacquet adjoint lift | untouched item |

- Change since `6355df4`: 3 README lines (1109, 3497–3498 joined to one), 2 docstring lines of `Suggested.lean`; `PROGRESS.md` and `STATUS.md` changed only by the merge of main and are identical to main's. No heading, layer, statement, *Needs:* item or Lean declaration is added, removed or retitled.
- Source locators: 3 (Skinner, Documenta Math. 14, headings of §§2.3.1, 2.3.2, 2.3.3 and the running heads of pp. 247, 249, 250, 251). None of the fifteen seeded targets lies in the changed lines.
- Cross-roadmap citations resolved: the 5 supplier items of §0.6's *Needs:* paragraph, 21 section ids, each found as a heading on main.
- Library: no declaration is newly cited; the pins were read from `lake-manifest.json`.
- Dependency check: `depcheck: 24 roadmaps, 125 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed for this folder (one note of form on `import Mathlib`). `lake env lean` on `Suggested.lean`: exit 0, the only warning `declaration uses sorry`.
- Pull request text: the entry for this roadmap was read against the 36-line diff from the merge base `72435ad`; every clause of it holds at this head, and it omits the two corrections (C01). The pull request changes 87 roadmap folders and nothing outside `TauCetiRoadmap/`.
- The padding probe and the downstream-use check were not repeated: no statement and no Lean declaration changed.

Overlap check: read QuaternionicModularForms, PadicFamilies and ClassicalSerreModularity (on main), as in the previous review. The change touches a source line and two sentences about the pins, so nothing new is shared. In untouched text, §§0.2a–0.2f here and QuaternionicModularForms both state the analytic quaternionic forms, the compact `U_P` and classicality (last section). Of the two other open pull requests that change this folder's pull request, one merges cleanly and the other conflicts in another folder's README, not in this one.

Source independence: changed passages only: 1 passage (the page ranges of §0.6's source line) compared with 1 source (Skinner); it holds section and page numbers only, no wording. Largest share by count of mentions, as in the previous review: Carayol (91; Skinner 66). The arrangement was not compared, because no layer is added, removed or reordered.

Research link: the roadmap's targets are the Galois representations of modular and Hilbert modular forms and their local properties: Deligne–Serre 1974 (weight one), Carayol 1986 (existence, compatibility away from ℓ), Scholl 1990 (motives), Saito 1997/2009 and Kisin 2008 (compatibility at ℓ), Skinner 2009 (remaining cases). Rests on the README's summary and sources and on Skinner's text.

## Not verifiable

- Kisin, Proposition 5.14 and Corollary 5.15 (§0.4, untouched Sources line): the author's file at the cited address is a DVI the sources service does not read, and the published version is paywalled; as in the previous review.
- The description's tree-wide counts (48 unsectioned layers → 0; unresolved citations 3188 → 3142; 446 unresolved and 2 cycles after merging main) were not recomputed; they state nothing about this folder.

## Source issues

- none

## For the human reviewers

- Ownership, untouched text: README §§0.2a–0.2f and QuaternionicModularForms (on main) state the same analytic quaternionic forms, compact `U_p`, Fredholm series and classicality; that roadmap's consumer list names this roadmap's §0.3. This change touches neither.
