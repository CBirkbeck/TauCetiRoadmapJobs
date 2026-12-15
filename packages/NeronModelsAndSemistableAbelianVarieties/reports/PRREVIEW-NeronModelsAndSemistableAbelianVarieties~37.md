# Review of NeronModelsAndSemistableAbelianVarieties (pull request #4856 at 3c041af)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines since `a3c0f35`, in which the pull request's title and description were read against this head. Every sentence of the description that concerns this folder (the new §6.15, its place in the list of new units, its use by AbelianSurfacesModularity in place of `gap:local-neighbourhoods`, the list entries and the reference entry) agrees with the folder's change against `main`, and the counts the title and opening state agree with the head. There is no finding, no small correction and no format note, and nothing is left for a human to decide.

## Previous findings

- The previous report (of `a3c0f35`) has no finding, no small correction and no format note; the folder is byte-identical at this head, so nothing was there to repair.

## Verified sound

| Statement | Instances tried | Values, this README | Values, source or other text | Result |
|---|---|---|---|---|
| 6.15, first item with its first Check (the section the description cites) | `p` odd, split Tate curves `E_p`, `E_{p(1+p)}` over `ℚ_p`, `N = p` | Kummer classes `p` and `p(1+p)`; `p(1+p) = p^a·x^p` forces `a ≡ 1`, then `1 + p ∈ (ℚ_p^×)^p` | `p`-th powers in `1 + pℤ_p` are `1 + p²ℤ_p` for odd `p`; `1 + p` is not one | holds: `E[p]` differ, neighbourhood depends on `N` |
| 6.15, third Check | ordinary `E₀/𝔽_p`, unit root `u`; `u = ±1` | `u² = 1` would give `a_p = ±(1 + p)` | Hasse: `|a_p| ≤ 2√p < p + 1` | holds: `u² ≠ 1` |
| Description: "NeronModelsAndSemistableAbelianVarieties: §6.15" in the list of new units | folder diff against `main` | 60 insertions, 2 deletions, README only; headings: 0 removed, 1 added (`### 6.15`) | the two changed old lines are a sentence appended in the Layer 6 dependencies and one in the AbelianSchemesAndArithmeticModuli contract | agrees |
| Description: "106 new units in 27 supplier roadmaps" | the list under "New units" | 27 list lines; units summed line by line: 106 | — | agrees |
| Description: "132 … citations" and "32 declarations closed by statements of the consumer"; title "164" | sum | 132 + 32 = 164 | title and opening sentence: 164 | agrees |
| Description: "changes 51 README files and twelve Lean files" | file list against `main` | 51 `README.md`, 12 `.lean`, no other file, none outside `TauCetiRoadmap/` | — | agrees |
| Description: "New units replace `gap:local-neighbourhoods` (NeronModelsAndSemistableAbelianVarieties §6.15, local constancy in p-adic families)" | AbelianSurfacesModularity README at this head | 0 occurrences of `gap:local-neighbourhoods`; §6.15 cited in seven *Needs:* or route lines | this README's consumer entry: "AbelianSurfacesModularity (local points at 2 and 3): the local constancy of 6.15" | agrees |
| Headline theorems (`Suggested.lean`) | file unchanged since `a3c0f35` | elaborates, `sorry` warnings at lines 68, 83, 112, 124 only | no declaration added, removed or restated against `main` | unchanged |

The rows of the previous reviews for untouched statements stand as in the previous review, of `a3c0f35`.

No section changed, so no changed section cites another roadmap and the citation table of the previous review (14 rows) stands.

- Source locators checked against the text: none; no passage changed. The seeded sample falls in no changed passage.
- Library declarations opened at the pin: none; no changed line names one and no Lean statement is touched.
- Cross-roadmap citations resolved: the seven lines of AbelianSurfacesModularity that cite §6.15 at this head, against the heading `### 6.15 Local constancy in p-adic families` of this README.
- The folder against `main`: 60 insertions and 2 deletions, README only; all 6 layers kept, no heading removed, one added (§6.15); the README holds no gap token and no "must provide" contract.
- Automatic checks: all passed; the note on the bare `import Mathlib` is not raised. Elaboration of `Suggested.lean`: `sorry` warnings only (lines 68, 83, 112, 124).
- Dependency check output: `depcheck: 33 roadmaps, 139 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Pull-request text: the title, the opening counts, the list of new units, the bullet on AbelianSurfacesModularity and the sentence "The other changes to suppliers are entries added to their own lists, reference-list entries for sources the new units cite" were read against this head; none is contradicted, and the description leaves no change of this folder unstated (no section removed or renumbered, no Lean declaration changed, no supplier dropped; AbelianSchemesAndArithmeticModuli §§A4.9–A4.10, newly used, is a section of a roadmap already among its suppliers).

Overlap check: read FaltingsFinitenessAndIsogenyTheorems, AbelianSchemesAndArithmeticModuli, ArithmeticGaloisRepresentations; nothing shared beyond what the earlier reviews record (AbelianSchemesAndArithmeticModuli owns the Weil pairings, Barsotti–Tate towers and Serre–Tate coordinates that §6.15 cites). No open pull request drops an id this README cites and none defines one it cites. #5417 and #6292 also change this roadmap; both merge cleanly with this head in this folder (#6292, at `559db08`, changes ten other lines of the README and conflicts with this pull request only in the READMEs of PadicHodgeTheory and ShimuraCompactifications). The five ids listed as added twice to a supplier are in other folders of this pull request, none cited by this README.

Source independence: changed passages only; no passage changed, so 0 passages were compared with 0 sources. No layer is added, removed or reordered, so contents were not compared.

Research link: §6.15 supplies the local points at 2 and 3 used for the modularity of abelian surfaces (Boxer–Calegari–Gee–Pilloni 2025, as AbelianSurfacesModularity cites it), resting on Kisin's local constancy (1999, Theorem 5.1) and Serre–Tate coordinates (Katz 1981, Theorem 2.1, through A4.10). The line rests on this README and the consumer's README.

## Not verifiable

- Kisin, *Local constancy in p-adic families of Galois representations*, Math. Z. 230 (1999), Theorem 5.1, at 6.15: paywalled and settled as cited by its locator alone; not read.
- The description beyond what concerns this folder and the counts above (the bullets on the other fifty folders) was not checked against those folders: each has a review of its own.

## Source issues

- none

## For the human reviewers

- none
