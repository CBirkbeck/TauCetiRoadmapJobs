# Review of ArakelovGeometryAndAbelianHeights (pull request #6706 at e8bfcaf)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `f51d636`, and this round read the pull request's title and description against the head. It is accepted with no finding. The description now describes this folder correctly (no new section; one locator of §1.14 corrected), so the previous review's correction on it is repaired. One small correction and two format notes, all on untouched text and carried from the previous review, do not block. Nothing is left for a human to decide.

## C01 — Untouched text: README.md, §§1.1–1.6: the sections do not name the Tau Ceti declarations that realise them

The pinned Tau Ceti has `TauCeti.HermitianBundle` with its dual, products, base change and degree (`NumberTheory/NumberField/HermitianBundle/`: `Basic.lean`, `Dual.lean`, `Prod.lean`, `BaseChange.lean`, `Degree/`). The README never names `HermitianBundle` (0 occurrences), so an implementer would re-prove these. A separate pull request could add an `*In Tau Ceti:*` line to each of these sections. This was C02 of the previous review; it lies in text this pull request does not touch.

## N01 — Untouched text: README.md, §5.3, line 1379: the Hodge line is written `ω̄_G|_S` and then "the extension `ω_G`" in one sentence

One notation for the Hodge line would read more clearly.

## N02 — Untouched text: README.md, §5.10, first Check, line 1597: "No power of it is principal" is not the whole reason §5.8 does not apply

§5.8 also covers the `r²`-th powers of a principal line, so the reason that settles it is that `χ(ℒ^{⊗n}) = 2n²` is never a fourth power (its 2-adic valuation is odd). The conclusion stands.

## Previous findings

- The previous report (of `f51d636`, accepted) had no finding R01, R02, …; its remarks are accounted for here.
- C01 of that report — repaired: the description now reads "ArakelovGeometryAndAbelianHeights gains no section. Its one change corrects the Faltings locator of §1.14 … to §3, p. 354", and the title counts 45 sections in eight roadmaps.
- C02, N01, N02 of that report — not repaired (untouched text): carried as C01, N01, N02 above.
- Its question for the author — settled: no README of this pull request cites ArakelovGeometryAndAbelianHeights §§5.1a–5.1d at this head.

## Verified sound

| target | statement | computed or read | agrees |
|---|---|---|---|
| 1.14 (the folder's one change against `main`; cited by the description) | sup-metric degree `log N(𝔟^{-1}) + Σ mult(v) log max abs(x_i)_v` is the log height | `x = (2,4)` over ℚ: `𝔟 = (2)`, `−log 2 + log 4 = log 2`; height of `(1:2)` is `log 2`. `x = (1,1)`: `0 = 0` | yes |
| 1.14 Fubini–Study comparison | `0 ≤ deg_FS − deg_sup ≤ ½[K:ℚ] log(n+1)` | `x = (1,1)`, `n = 1`: `½ log 2 − 0 = ½ log 2`, bound attained; `x = (1,0)`: `0 − 0 = 0` | yes |
| description, this folder's bullet | "gains no section"; locator from "§3, Lemma 3 and its proof, p. 356" to "§3, p. 354" | folder diff against `main`: 1 insertion, 1 deletion, line 501 of README.md, exactly that replacement; 0 headings, 0 Lean declarations changed | yes |
| description, sections not carried | Layers 1A–1B, §§1.2a, 1.5a, 1.5b, 1.6a, 5.1a–5.1d "stay in #3027" | head has §§1.1–1.15 and 5.1–5.10 only; no lettered heading; no other folder of the pull request cites them | yes |
| title and counts | "45 sections in eight roadmaps"; "18 files"; "six `Suggested.lean` files" | section headings added against `main`: 31 + 3 + 3 + 2 + 2 + 2 + 1 + 1 = 45 in 8 roadmaps; 18 files changed; 6 `Suggested.lean` among them | yes |

The rows of the other statements stand as in the previous review, of `f51d636`: the folder is identical at this head.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (none changed since `f51d636`) | no cross-roadmap citation added or changed | n/a | n/a | §1.14's *Needs:* line, unchanged against `main`, cites §1.7, §1.12, Mathlib and Tau Ceti only |

- Change since `f51d636`: 0 lines in the folder; against `main`: 2 lines (one locator).
- Pull request text: title and description read against the head; 5 claims computed (table); no sentence contradicted, no change of this folder left unstated.
- Source locators: none changed since `f51d636`; none re-read. Seeded sample: no target lies in changed text.
- Cross-roadmap citations: none unresolved for this README; no folder of the pull request cites a section this folder lacks.
- Dependency check: `depcheck: 41 roadmaps, 142 edges, 0 problem(s)`; no upward edge, no cycle.
- Automatic checks: all passed. `Suggested.lean` elaborates with no output; it declares nothing (40 lines, a docstring), so there was no declaration to probe.
- Record: 6 layers at the merge base, all kept with their titles; no item removed.
- Changes outside the folders this pull request owns: none.

Overlap check: read SlopesOfHermitianVectorBundles (main), FaltingsFinitenessAndIsogenyTheorems (main) and ArakelovGeometryAndAbelianHeightsPartII (this head); nothing shared: the slope theory stays with SlopesOfHermitianVectorBundles, and the three other open pull requests that change this folder are named in the description's merge-order block.

Source independence: changed passages only; none changed since `f51d636` (against `main` the change is one locator, compared in the previous review with Faltings 1983, p. 354, none shared). Arrangement not compared: no layer added, removed or reordered.

Research link: the roadmap states Faltings heights and their finiteness (Faltings 1983; Deligne 1985; Faltings–Chai 1990; Raynaud 1985) with Bost's lower bound and the Gaudron–Rémond period estimates, the inputs of the isogeny theorems consumed by FaltingsFinitenessAndIsogenyTheorems. Rests on the README's sources and Downstream section.

Scope: mainstream mathematics — Faltings, Invent. Math. 73 (1983) 349–366; Faltings–Chai, Springer Ergebnisse 22 (1990); Bost, Astérisque 237 (1996), Sém. Bourbaki 795; Gaudron–Rémond, Comment. Math. Helv. 89 (2014). Bost verified on its Numdam cover page, Faltings in two cached bibliographies; the others as the README lists them. No cited author is the pull request's author; Tau Ceti has `HermitianBundle` and Arakelov heights.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
