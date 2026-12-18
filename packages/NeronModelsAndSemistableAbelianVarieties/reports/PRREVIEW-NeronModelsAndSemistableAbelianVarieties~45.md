# Review of NeronModelsAndSemistableAbelianVarieties (pull request #4856 at 453ffe3)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 43 changed lines since `1fc8d0f`. All 43 lines lie in the two generated progress files of the folder (`PROGRESS.md`, `STATUS.md`); they came in with a merge of `main` and are identical to `main`'s files, while `README.md` and `Suggested.lean` are unchanged. The pull request's title and description, rewritten since the last review (187 declarations, 106 new units), agree with this head where they concern this folder. There is no finding, no small correction and no format note, and nothing is left for a human to decide.

## Previous findings

- The previous report (of `1fc8d0f`) has no finding, no small correction and no format note, so nothing was there to repair.

## Verified sound

| Statement | Instances tried | Values, this README | Values, source or other text | Result |
|---|---|---|---|---|
| 1.9a, good reduction of a closed subscheme of the generic fibre (the statement the changed progress text cites) | `𝒜` an elliptic scheme over `ℤ_p`, `p` odd; `H` a `ℚ_p`-point; control `H = Spec L`, `L = ℚ_p(√p)` | point: closure is a section, `≅ Spec ℤ_p`, smooth of relative dimension `0 = dim A − 1`; control: closure a rank-2 order, special fibre `k[ε]/ε²`, not smooth | changed text: good reduction at `s` iff the closure's special fibre is smooth over `k(s)`: `Spec k` smooth, `k[ε]/ε²` not | agree on both instances |
| The folder since `1fc8d0f` | diff of the folder between the two heads | 25 insertions, 18 deletions: `PROGRESS.md` 7, `STATUS.md` 36; `README.md`, `Suggested.lean` 0 | diff of the folder against `main`'s tip: `README.md` only | the changed lines are `main`'s text |
| The folder against the merge base | diff against `30a4ed9` | 60 insertions, 2 deletions, README only; one heading added, `### 6.15`; 0 layers removed or retitled | — | unchanged since the previous review |
| Title "187"; "140 gap declarations become ordinary citations: 107 … and 33"; "47 declarations closed by statements of the consumer" | sums | 107 + 33 = 140; 140 + 47 = 187 | title: 187 | agrees |
| Description: "106 new units in 27 supplier roadmaps" | the list under "New units" | 27 list lines; units summed line by line: 106; this folder's line: §6.15 | folder diff: one heading added, `### 6.15` | agrees |
| Description: "changes 51 README files and fourteen Lean files" | file list against the merge base | 51 `README.md`, 14 `Suggested.lean`, no other file, none outside `TauCetiRoadmap/` | — | agrees |
| Description: new units replace `gap:local-neighbourhoods` (this roadmap's §6.15) | AbelianSurfacesModularity README at this head | 0 occurrences of the gap token; 14 lines name 6.15 | this README's heading `### 6.15 Local constancy in p-adic families` | agrees |
| Headline theorems (`Suggested.lean`) | file unchanged since `1fc8d0f` | elaborates; `sorry` warnings at lines 68, 83, 112, 124 only | no declaration added, removed or restated | unchanged |

The rows of the previous reviews for untouched statements stand as in the previous review, of `1fc8d0f`.

No section of the README changed, so there is no changed section that cites another roadmap and no citation table. The suppliers that 1.9a and 1.8 cite were opened again because their folders changed since `1fc8d0f`: AbelianSchemesAndArithmeticModuli still has `### A0.1`–`### A0.3`, `## Layer A1`, `### A1.1`, `### A1.2`, `### A1.8`; FiniteFlatGroupsAndIntegralPadicHodgeTheory still has `### R07.1.20`; AlgebraicModuliForArithmeticGeometry still has `### 5.4` with `ArithmeticModuli.DMSchematicClosure.stack`.

- Source locators checked against the text: none; the changed lines carry no source locator. The seeded sample (1.1, 1.5, 1.11, 2.2, 3.5, 3.11, 4.1, 4.3, 4.5, 4.12, 5.3b, 5.6, 5.7, 6.0, 6.0a) falls in no changed passage.
- Library declarations opened at the pin: none; no changed line of the README or the Lean file names one.
- Cross-roadmap citations resolved: 9 headings in three suppliers, listed above.
- No gap token and no "must provide" contract in the README.
- Automatic checks: all passed; the note on the bare `import Mathlib` is not raised. Elaboration of `Suggested.lean`: `sorry` warnings only (lines 68, 83, 112, 124).
- Dependency check output: `depcheck: 43 roadmaps, 156 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Changes outside the roadmap folders the pull request owns: none (51 folders under `TauCetiRoadmap/`, nothing else).
- Pull-request text: the title, the opening counts, the list of new units and the bullet on AbelianSurfacesModularity were read (the description as it stands on the pull request) against this head; none is contradicted, and no change of this folder is left unstated.

Overlap check: read FaltingsFinitenessAndIsogenyTheorems, AbelianSchemesAndArithmeticModuli, ArithmeticGaloisRepresentations; nothing shared beyond what the earlier reviews record (AbelianSchemesAndArithmeticModuli owns the abelian-scheme carriers, Weil pairings and Serre–Tate coordinates that this roadmap cites). The first and third did not change since `1fc8d0f`; the second changed two *Needs:* lines that do not concern this roadmap. No open pull request drops an id this README cites and none defines one it cites. #5417 and #6719 also change this roadmap; each merges cleanly with this head, and so does `main`'s tip. The four ids listed as added twice to a supplier are in other folders of this pull request, none cited by this README.

Source independence: changed passages only; the changed lines are generated progress text about the library and hold no prose from a source, so 0 passages were compared with 0 sources. No layer is added, removed or reordered, so contents were not compared.

Research link: §6.15 supplies the local points at 2 and 3 used for the modularity of abelian surfaces (Boxer–Calegari–Gee–Pilloni 2025, as AbelianSurfacesModularity cites it), resting on Kisin's local constancy (1999, Theorem 5.1) and Serre–Tate coordinates (Katz 1981, Theorem 2.1, through A4.10). The line rests on this README and the consumer's README.

Scope: mainstream mathematics — the pull request adds one section to a roadmap on main, §6.15, whose headline input is Kisin, Math. Z. 230 (1999), 569–593 (Springer; venue verified from the DOI's registered metadata); the roadmap's base text is Bosch–Lütkebohmert–Raynaud, Néron Models (Springer, 1990). No cited author matches the pull request's author.

## Not verifiable

- Kisin, *Local constancy in p-adic families of Galois representations*, Math. Z. 230 (1999), Theorem 5.1, at 6.15: paywalled and settled as cited by its locator alone; not read.
- The description beyond what concerns this folder and the counts above (the bullets on the other fifty folders) was not checked against those folders: each has a review of its own.
- The generated progress text describes library declarations added after the pinned Tau Ceti (good reduction of closed subschemes); they are not at the pin and were not opened.

## Source issues

- none

## For the human reviewers

- none
