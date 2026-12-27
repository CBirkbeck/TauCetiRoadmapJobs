# Review of NonordinaryCMSpecialValues (pull request #7284 at 26b4db1)
**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `b41d2ab`: the folder is byte-for-byte what the previous review accepted, and the commits since then touch four other roadmaps and the fingerprint record only. This round read the pull request's title and description against the folder's change (six `### Dependencies` paragraphs whose bare labels `AL.1` and `AL.5` became named sections of AutomorphicLFunctionsAndLocalFactors); no sentence of either is contradicted by this head and nothing the folder changes is left unstated. Accepted, with no small correction and no format note; nothing is left for a human to decide.

## Previous findings

The previous report had no finding, no small correction and no format note; there is nothing to account for.

## Verified sound

The diff changes no statement; the rows are for §1.3, a statement the pull request's changed Dependencies paragraph of Layer 1 cites AL.1.3.5 for.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.3 Check, `E/F = ℂ/ℝ`, `χ(z) = (z/z̄)^k`: `ε = χ(i)` | `k = 0, 1, 2, −1` | `i^{2·abs k}`: `1, −1, 1, −1`; `χ(i) = (i/(−i))^k = (−1)^k`: `1, −1, 1, −1` | equal | none |
| §1.3 Check, ramified `E = F(√ϖ_F)`, `χ` unramified, `χ(√ϖ_F) = −1` | residue characteristic odd, `ψ_F` of exponent 0 | `χ(ϖ_F) = (−1)² = 1` (trivial on `F×`); exponent of `ψ_E` is 1, so `ε(1/2) = χ(ϖ_E)^1 = −1`; right side `χ(√ϖ_F) = −1` | equal | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `b41d2ab`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 0 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.5.1.1 | yes, `AL.5.1.1 Finite Euler corrections at critical points` | yes | unchanged since `b41d2ab` |
| Layer 1 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.1.1.1, AL.1.3.1, AL.1.3.4, AL.1.3.5, AL.5.1.1 and AL.5.3.2 | yes, all six headings present at this head | yes | unchanged since `b41d2ab` |
| Layer 2 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.5.1.1 | yes | yes | unchanged |
| Layer 4 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.1.3.4 and AL.1.3.5 | yes | yes | unchanged |
| Layer 5 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.1.1.1 and AL.5.1.1 | yes | yes | unchanged |
| Layer 6 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.1.3.5 and AL.5.1.1 | yes | yes | unchanged |

- Change since `b41d2ab`: 0 lines in the folder; AutomorphicLFunctionsAndLocalFactors, the one supplier the pull request's edits here cite, is unchanged too. Source locators checked: 0 (no passage of the seeded sample or any other is changed).
- Cross-roadmap citations resolved: 6 section ids of AutomorphicLFunctionsAndLocalFactors, each opened by its heading at this head. Library declarations opened: 0 (`Suggested.lean` is unchanged since the merge base).
- Pull request's text: the title and the bullets "Narrow prerequisite citations to `AL.0`–`AL.5` …" and "Align the supplier summaries for … CM Gauss sums …" describe this folder's change (12 lines, six Dependencies paragraphs; no heading, layer or Lean declaration added or removed; no supplier added or dropped, since each paragraph already named the same roadmap by label). Nothing is contradicted.
- Elaboration: `lake env lean` on `TauCetiRoadmap/NonordinaryCMSpecialValues/Suggested.lean` gives only `declaration uses sorry` warnings.
- Automatic checks: all passed at this head, the targeted build and the supplier-gap check included. Rerun: `depcheck: 169 roadmaps, 965 edges, 0 problem(s)`; `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`.
- Record: 7 layers kept with their ids and titles; `core = true` is set; the diff outside the pull request's own folders and its record file is empty.
- Filed text: none found.

Overlap check: read ModularIwasawaMainConjecturesPartII, InertAnticyclotomicCMMainConjecture, KatoEulerSystems; nothing shared with two owners: the first two cite this roadmap, and the theta unit is owned by KatoEulerSystems §0.0 and cited here. One other open pull request changes this roadmap's folder and merges cleanly with this one; no open pull request drops an id cited here.

Source independence: changed passages only; 0 passages compared with 0 sources: nothing in the folder changed since `b41d2ab`. Arrangement not compared: the diff adds, removes and reorders no layer.

Research link: the roadmap proves the parity dichotomy and almost-all nonvanishing of central Hecke `L`-values in anticyclotomic towers (Rohrlich 1984, Jia 2024), Finis's divisibility theorem (2006) and the unit theorem of Burungale–Kobayashi–Ota (2021), via Kato's reciprocity law for CM characters (Kato 2004); README summary and references.

Scope: mainstream mathematics — the change adds no section, target or source. Headlines: Rohrlich, Invent. Math. 75 (1984); Finis, Ann. of Math. 163 (2006); Burungale–Kobayashi–Ota, Ann. of Math. 194 (2021), venues read on the texts' first pages; Jia read as arXiv:2412.05867v1, Acta Arith. per the README, not verified. No source is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- The automatic fingerprint report could not be made at this head, so the kinds in the pull request's record file were not checked in this round; the record's entry for this roadmap is unchanged since `b41d2ab`.
- Jia's publication in Acta Arithmetica: only the arXiv version was read; the README's locators are to that version.

## Source issues

- none

## For the human reviewers

- none
