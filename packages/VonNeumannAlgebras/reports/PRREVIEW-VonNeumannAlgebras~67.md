# Review of VonNeumannAlgebras (pull request #3027 at 9b33c79)

**Verdict:** accepted

**Summary.** An incremental re-review of the 50 lines changed since `f9436a3`. They are all in the two generated files `STATUS.md` and `PROGRESS.md`, brought in by a merge of `main` and identical to `main`'s copies; `README.md` and `Suggested.lean` are byte for byte as the previous review read them, and the folder's change against `main` is still the 45 README lines of V9.IntegrableDiscreteSeries. There are no findings: accepted, with one small correction and one format note carried from the previous review, neither blocking. The same two items are left for the human reviewers: the two printed sources of the added item have no legal copy.

## C01 — Untouched text: the module docstring of `Suggested.lean` (lines 58–60) says the pins have "no square-integrable representation or formal degree", and the pinned Tau Ceti has both

A reader of the docstring concludes that Layer 9's formal degree cannot be written against the pins, and an implementer of V9.IntegrableDiscreteSeries would look for a carrier that is already there. At the pin, `TauCeti/RepresentationTheory/Continuous/Unitary/SquareIntegrable.lean` declares `ContRepresentation.squareIntegrableVectors` and `ContRepresentation.coeffLp`, and `TauCeti/RepresentationTheory/Continuous/Unitary/FormalDegree.lean` declares `ContRepresentation.HasFormalDegree` and `ContRepresentation.formalDegree`. The folder's own `STATUS.md`, as merged from `main` at this head, now says the same ("Layer 9 its formal degree"). The docstring's second reason stands: the covolume formula is an identity between Layer 7 coupling dimensions, which the pins lack.

The pull request did not write this line and its change does not depend on it, so this is a remark for a separate pull request: keep the second reason and replace the first, for example "the pinned Tau Ceti has `ContRepresentation.formalDegree`, but the covolume formula is an identity between Layer 7 coupling dimensions".

## N01 — `*` denotes both convolution and the involution in the route of V9.IntegrableDiscreteSeries

In the route (lines 2565 and 2569), `e_π*=e_π` and `e_π*f**f*e_π` can be read in more than one way. Writing the involution as a superscript (`e_π^*=e_π`, `e_π * f^* * f * e_π`) would remove the ambiguity. Carried from the previous two reviews.

## Questions for the author

- Does Barnes state the range of `ρ(e_π)` for an arbitrary unitary representation ρ at Lemma 1, p. 233, with Proposition 1 on pp. 230–231, as the locator says? No legal copy of the paper could be read. (Carried.)
- Does Goodman–de la Harpe–Jones §3.3 state Schur orthogonality and the formal degree without second countability, as the sentence at line 2518 does under that locator? The statement is true in that generality; the book could not be read. (Carried.)

## Previous findings

- none: the previous review (of `f9436a3`) had no findings. Its C01 (the `Suggested.lean` docstring on Layer 9) is not repaired and is C01 above; its N01 (two uses of `*`) is not repaired and is N01 above. Neither file changed since that head.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Layer 4 trace on positive operators, as the merged status text cites it: `Tr(A†A)=Tr(AA†)` | `A=E₁₂` in `M₂(ℂ)`; `A=diag(1,2)·E₁₂+E₂₁` | `A†A=E₂₂`, `AA†=E₁₁`: traces 1 and 1; second: `A†A=diag(1,1)`, `AA†=diag(1,1)`: 2 and 2 | holds | none |
| Layer 4 trace norm, as the merged status text cites it: `‖T‖₁=Tr|T|` | `T=E₁₂`; `T=diag(1,−2)` | `|E₁₂|=E₂₂`, trace 1, singular values (1,0), sum 1; `|T|=diag(1,2)`, trace 3, singular values sum 3 (plain `Tr T=−1` would be wrong) | holds | none |
| V9.IntegrableDiscreteSeries sign convention (the folder's one changed statement against `main`; text unchanged since `f9436a3`) | `G=S¹`, `π=zⁿ`, `ρ=zᵐ` | `e_π=z⁻ⁿ`; `ρ(e_π)=∫z^(m−n)=δ_(mn)`; without the conjugate `δ_(m,−n)` | holds | none |

The rows of the previous review for the remaining statements stand as in that review, of `f9436a3`: no statement changed since.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| V9.IntegrableDiscreteSeries (unchanged since `f9436a3`; re-resolved because `main` moved) | BanachAlgebras §7.2 | yes, on `main`, "7.2 Convolution and approximate identities" | yes, as in the previous review | BanachAlgebras is not changed by this pull request |
| V9.IntegrableDiscreteSeries | BanachAlgebras §7.3 A7.IntegratedRepresentations | yes, on `main`, "7.3 Integrated representations" | yes, as in the previous review | — |

- The change since `f9436a3`: 29 insertions and 21 deletions, all in `STATUS.md` and `PROGRESS.md`; both files equal `main`'s (the diff of the folder against `main` shows `README.md` only, 44 insertions and 1 deletion). No README heading, labelled item or Lean declaration added, removed or retitled; 14 layers at the merge base and at this head. The library pins did not change.
- Files changed outside the folder since `f9436a3` come from the merge of `main`; against the merge base the pull request changes nothing outside `TauCetiRoadmap/` and only the folders it declares as its own.
- Library declarations opened at the pin: `ContRepresentation.HasFormalDegree`, `ContRepresentation.formalDegree` (`TauCeti/RepresentationTheory/Continuous/Unitary/FormalDegree.lean`), for C01.
- Cross-roadmap citations resolved: 2 (the table), both on `main`. No citation and no Lean name of the README is unresolved.
- Source locators checked against the text: 0. The seeded sample (1.1–1.3 and the sections of Layer 11) lies wholly outside the change and was not re-read; no locator is flagged unverified in the README.
- Dependency check: `depcheck: 35 roadmaps, 146 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed.
- Elaboration: `lake env lean` on `TauCetiRoadmap/VonNeumannAlgebras/Suggested.lean` gave 33 `declaration uses sorry` warnings and nothing else. No declaration changed, so the one-tactic probe and the `#check` comparison were not repeated; the elaborated signatures show no lost section binder.
- Pull request text: the title and description do not describe this folder beyond the general sentence that existing roadmaps receive sections "stated in the generality of its source", which the added item satisfies; the merge-order block lists this roadmap as changed by this pull request. Nothing is contradicted by this head, and the folder has no removal or renumbering to state.

Overlap check: read AmenableTracesOnCStarAlgebras, CStarAlgebras, FactorRigidity (on `main`; the open revision that touches them and this folder only marks core roadmaps and merges cleanly with this head); the results list was empty; nothing shared: the projector of V9.IntegrableDiscreteSeries is stated only here, and `L¹(G)` with its integrated representations is owned by BanachAlgebras §§7.2–7.3 and cited.

Source independence: changed passages only; the passages changed since `f9436a3` are generated status and progress text with no source locators, so 0 passages were compared with 0 sources. No layer added, removed or reordered, so the arrangement was not compared; largest share of the README's locators as an earlier review counted it: anantharaman-popa, 38 of about 139. Barnes 1980 and Goodman–de la Harpe–Jones, the sources of the item this pull request adds, could not be read legally.

Research link: Layer 13 states the classification of injective factors (Connes; Haagerup 1987, 2016). The added projector (Barnes 1980), with Layer 9's formal degrees (Goodman–de la Harpe–Jones), is the general theorem of which RowTowerAndRallisIdentities 5.2a is the second-countable case. Rests on the README's Summary and References.

## Not verifiable

- Barnes 1980, Lemma 1 (p. 233) and Proposition 1 (pp. 230–231), cited in V9.IntegrableDiscreteSeries: no legal copy (looked in the texts the project holds; the publisher's page is paywalled). The statement was checked by computation only.
- Goodman–de la Harpe–Jones, §3.3, pp. 142–148: a book with no legal copy among the texts the project holds; its hypotheses on G were not read.

## Source issues

- none

## For the human reviewers

- Not tested: Barnes 1980 (Proc. Edinburgh Math. Soc. 23, 229–238, DOI 10.1017/S0013091500003114), the only source of V9.IntegrableDiscreteSeries (README lines 2551–2562), has no legal copy; its locators and the item's wording were not compared with it.
- Not tested: Goodman–de la Harpe–Jones §3.3, cited at README line 2521 for Schur orthogonality and formal degree stated without second countability, could not be read; whether the book assumes it is unchecked.
