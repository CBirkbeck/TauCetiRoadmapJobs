# Review of IntegralIwasawaTheory (pull request #3027 at 96d16ca)

**Verdict:** accepted

**Summary.** An incremental re-review of the 42 lines changed since `382c87f`: all of them lie in the two generated files `STATUS.md` and `PROGRESS.md`, which arrived with the merge of `main` and are `main`'s text; `README.md` and `Suggested.lean` are byte for byte what the previous review read, and the pinned libraries did not move. The file still elaborates with `sorry` as its only warning, the dependency check is clean, and the supplier sections the two added units cite still resolve after the merge. Accepted with no finding and no small correction; three format notes are carried over, none blocking, and the host of the Kolster 2009 notes is still left to the human reviewers.

## N01 — Mathlib at the pin has a carrier for the `Ш¹` of §10.5a

Carried over; not taken up, and optional. `ContinuousCohomology.tateShafarevich` (Mathlib, `RepresentationTheory/Homological/ContCohomology/Sha.lean`) is the common kernel of the restrictions to a family of extensions; for p odd and `i≠1`, with the family of all completions, it is the `Ш¹(K,ℚ_p/ℤ_p(1−i))` of §10.5a. A clause in §10.5a could name it.

## N02 — The `*Needs:*` line of §12.3a does not list what the passage to `E(μ_p)` uses

Carried over; the line is unchanged ("§§10.4, 10.5, 12.1, 12.3; LFunctions Layer 5 …"). The last step of the route identifies the `χ⁻¹`-parts over E with those over `E(μ_p)` by restriction in degree prime to p, which is ProfiniteCohomology Layer 6 (change of groups); "ProfiniteCohomology Layer 6 for restriction and corestriction" would complete the line.

## N03 — Untouched text: in §3.5 the gloss "Leopoldt finiteness" stands opposite §2.6, which is weak Leopoldt

Carried over; the line (585) is `main`'s and this change does not affect it. "Weak Leopoldt" would match the title of the cited section. For a separate pull request.

## Previous findings

The previous report, at `382c87f`, had no finding and no small correction. Its three format notes are accounted for here.

- N01 (Mathlib carrier for `Ш¹`) — not taken up (optional): §10.5a is unchanged; written again as N01.
- N02 (`*Needs:*` line of §12.3a) — not taken up: the line is unchanged; written again as N02.
- N03 (gloss in the `*Needs:*` line of §3.5) — not taken up: `main`'s text, line 585 unchanged; written again as N03.

## Verified sound

The diff changes no statement. The row is for the statement the changed generated text reports on (the subfields of a ℤ_p-extension), which the README states in the last bullet of §0.2b.

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| §0.2b, last bullet: in a `ZpExtension`, every finite intermediate field is a unique layer, fixed by its degree; every proper intermediate field is finite | Γ=ℤ_p, any p; p=2, n=1; n=0; the top field; rank 2 | closed subgroups of ℤ_p: 0 and `pⁿℤ_p`, index pⁿ, one per n; p=2: `2ℤ₂` the only index-2 subgroup; n=0: K, degree 1; subgroup 0 ↔ L, infinite, so "proper" is needed; `ℤ_p²` has p+1 open subgroups of index p, none of the form `pⁿℤ_p²` | true as stated, and rightly restricted to rank one; the uniform-layer bullet above it covers higher rank by containment only | none |

The rows of the previous review for the untouched statements stand as in that review, of `382c87f`.

No section of the README changed, so no changed section cites another roadmap. The citations of the two units this pull request adds were resolved again at this head, since the merge moved the suppliers:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §10.5a | ProfiniteCohomology Layers 5–12 | yes, on main (Layer 5 exact sequences, Layer 6 change of groups) | yes | supplier README unchanged since `382c87f` |
| §12.3a | LFunctions Layer 5 | yes, on main ("finite-order Hecke L-functions") | yes | only LFunctions' generated status files changed since `382c87f` |

- Changed passages: 42 lines, all in `STATUS.md` and `PROGRESS.md`; both files are identical to `main`'s. `README.md` and `Suggested.lean`: no difference from `382c87f`. Against the merge base the folder's own change is still 84 insertions and 8 deletions in those two files: 13 layers kept, two units added (10.5a, 12.3a), no Lean declaration removed or restated.
- Seeded sample: none of the fifteen targets lies in a changed passage; they stand as checked before. The README flags no locator as unverified. Source locators checked this round: 0 (no passage citing a source changed).
- Library declarations opened at the pin: Tau Ceti `TauCeti.ZpExtension.finrank_layer` (`TauCeti/FieldTheory/Galois/ZpExtension.lean`). The classification theorems the generated status names (`layer_eq_iff_finrank_eq`, `exists_layer_eq_of_ne_top`) are not in that file at the pin, so the README owes no `*In Tau Ceti:*` line for them; the pins are the same as at `382c87f`.
- Cross-roadmap citations resolved: the 2 rows above; the tool's list of citations found nowhere is empty. Consumers at this head: UniformWildKernelBounds cites §10.5a, BernoulliBoundsForClassGroupEigenspaces cites §12.3a (10.1, 12.1 and its Layer 13 opening); both units still state what is cited.
- Pull request text: the description's sentences on this roadmap (its `Suggested.lean` proves the Layer 0 closedness, openness and instances that `main` admits; BernoulliBoundsForClassGroupEigenspaces cites §12.3a in 10.1 and 12.1) agree with the head; `main` still admits those four propositions. The pull request's head has moved past `96d16ca` since; this folder is identical at the newer head.
- Automatic checks: all passed on this head; run by hand, the only lines reported are the files of the pull request's other roadmap folders, which are its own. Nothing outside the roadmap folders is changed. Dependency check: `depcheck: 24 roadmaps, 105 edges, 0 problem(s)`, no UPWARD or CYCLE line. Elaboration of `Suggested.lean`: exit 0, sixteen `declaration uses sorry` warnings and nothing else; no `set_option`.
- Other open pull requests: #5277, #5417 and #5447 change this roadmap and each merges cleanly with this one. No id this README cites is dropped by an open pull request, and this pull request drops no id.

Overlap check: read EulerSystemsCyclotomicMainConjecture, CyclotomicClassGroupsAndStickelberger, SelmerIwasawaCohomology; nothing shared with the changed passages.

Source independence: changed passages only; 0 passages compared with 0 sources, since the change touches no prose of the README and no docstring (the generated status files cite no source); no layer is added, removed or reordered, so no arrangement was compared.

Research link: §10.5a is Schneider's (1979) description of the kernels of localization by twisted coinvariants of the split Iwasawa module, used by Kolster–Movahhedi (2000) for co-descent and capitulation of étale wild kernels; §12.3a is the character form of the cohomological Lichtenbaum formula, a consequence of Wiles's main conjecture (Kolster 2009, Theorem 3.3). Rests on the README and the three texts read.

## Not verifiable

- none in the changed passages.

## Source issues

- none

## For the human reviewers

- **Licence.** Kolster 2009, cited for §12.3a (README References, labelled "Author notes"), is hosted on the Maine–Québec conference site (`maine-quebec.mat.ulaval.ca`), not on the author's own page.
- The decision that published theorems of the RiemannHypothesisForDirichletLFunctions family live in general roadmaps was applied: §§10.5a and 12.3a state in full what UniformWildKernelBounds 1.1 and BernoulliBoundsForClassGroupEigenspaces 10.1 cite.
