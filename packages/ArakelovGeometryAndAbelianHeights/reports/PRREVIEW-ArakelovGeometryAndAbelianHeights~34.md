# Review of ArakelovGeometryAndAbelianHeights (pull request #6706 at f51d636)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `2eed295`. It is accepted with no finding. The folder's whole change is now one locator in §1.14 (Faltings, §3, p. 354, in place of "Lemma 3 and its proof, p. 356"), which was read at its page and is right; the nineteen sections that the previous review's three findings concerned are no longer in this folder, so R01–R03 are repaired. There are two small corrections (the description still announces those nineteen sections; one on untouched text) and two format notes on untouched text, none blocking. One point is left for a human: at the branch's later tip another folder of this pull request cites sections of this roadmap that this folder does not have.

## C01 — The title and description still say this folder gains nineteen sections; at this head it gains none

A reader of the description expects Layers 1A–1B and §§5.1a–5.1d to reach `main` with this part and may cite them. The description says "ArakelovGeometryAndAbelianHeights (19): constructions on hermitian vector bundles, heights of linear maps and Bost's slope inequality (1A), the Harder–Narasimhan filtration (1B), and Mumford's good forms and metrics along a normal crossings divisor (5.1a–5.1d)", and the title and opening sentence count "75 sections in ten roadmaps".

At this head the folder differs from `main` by one line of `README.md`: in §1.14 (line 501) the Faltings locator reads "§3, p. 354". No heading, layer or `Suggested.lean` line is added or removed. The bullet would be right as, for example: "ArakelovGeometryAndAbelianHeights: no new section; the Faltings locator of §1.14 is corrected to §3, p. 354. The slope sections (1A, 1B, 1.2a, 1.5a, 1.5b, 1.6a) and Mumford's good metrics (5.1a–5.1d) stay in #3027, with the revisions of SlopesOfHermitianVectorBundles and SingularHermitianMetricsAndL2Methods that make their sections corollaries." The counts in the title and the opening sentence fall by these nineteen sections and by this roadmap, and "`Suggested.lean`: … notes in two on why their new headlines are not yet statable" no longer includes this folder.

## C02 — Untouched text: README.md, §§1.1–1.6: the sections do not name the Tau Ceti declarations that realise them

The pinned Tau Ceti has `TauCeti.HermitianBundle` with `rank` and `rescale` (`NumberTheory/NumberField/HermitianBundle/Basic.lean`), `dual`, products and `baseChange`, and `degree`, `normalizedDegree` and `slope` with additivity, duality and base change (`HermitianBundle/Degree/Det/`). The README never names `HermitianBundle`, so an implementer would re-prove these. A separate pull request could add an `*In Tau Ceti:*` line to each of these sections. This was C05 of the previous review of this pull request; it lies in text the change does not touch.

## N01 — Untouched text: README.md, §5.3, line 1379: the Hodge line is written `ω̄_G|_S` and then "the extension `ω_G`" in one sentence

One notation for the Hodge line would read more clearly. This was N03 of the previous review.

## N02 — Untouched text: README.md, §5.10, first Check, line 1597: "No power of it is principal" is not the whole reason §5.8 does not apply

§5.8 also covers the `r²`-th powers of a principal line, so the reason that settles it is that `χ(ℒ^{⊗n}) = 2n²` is never a fourth power (its 2-adic valuation is odd). The conclusion stands. This was N04 of the previous review.

## Questions for the author

- At the branch's tip (750d48d, five commits after the head reviewed here, none touching this folder), `SingularHermitianMetricsAndL2Methods/README.md` lines 2497 and 2536 cite "ArakelovGeometryAndAbelianHeights §§5.1a–5.1d". This folder has no such sections at that tip either. Is that citation meant to wait for the part of #3027 that carries §§5.1a–5.1d? It belongs to that folder's review at that head, so it is asked here and not raised.

## Verified sound

| target | statement | computed or read | agrees |
|---|---|---|---|
| 1.14 locator (changed) | Faltings §3, p. 354 identifies the height of `x ∈ ℙⁿ(K)` with the degree of the pulled-back metrized `O(1)` | Faltings line 230–257: degree `log #(P/Rp) − Σ ε_v log‖p‖_v`, height `Grad(ρ^*O(1))/[K:ℚ]`, printed page 354 | yes |
| 1.14 old locator | "Lemma 3 and its proof, p. 356" | Faltings line 323: Lemma 3 is finiteness for logarithmically singular metrics, not the identification | change is right |
| 1.14 sup degree | `deg^ = log N(𝔟^{-1}) + Σ mult(v) log max abs(x_i)_v` | `x = (2,4)` over ℚ: `−log 2 + log 4 = log 2` = log height of `(1,2)`; `x = (1,1)`: 0 | yes |
| 1.14 against Faltings' formula | his degree on `P = 𝔟`, `p = X₀(x)` | `x = (2,4)`: `#(𝔟/2ℤ) = 1`, `−log(2/4) = log 2`; `ε_v = mult(v)` | yes |
| 1.14 normalisation | Mathlib's height relative, Faltings' absolute | Faltings divides by `[K:ℚ]`; README line "it is `[K:ℚ]` times the absolute height" | consistent |
| 1.14 Fubini–Study | `0 ≤ deg^_FS − deg^_sup ≤ ½[K:ℚ] log(n+1)` | `x = (1,1)`, `n = 1`: `½ log 2 − 0 = ½ log 2`, the upper bound attained; `x = (1,0)`: 0 | yes |
| 1.14 scaling | `D_{c·x} = D_x − (c)` | `c = 2`, `x = (1,2)`: finite term falls by `log 2`, archimedean rises by `log 2`, degree unchanged | yes |
| R01–R03 of the previous review | Layers 1A–1B, §§1.2a, 1.5a, 1.5b, 1.6a, 5.1a–5.1d; the docstring bullet | absent at this head: 0 headings added against `main`; `Suggested.lean` identical to `main`'s | repaired |
| C01 | description: nineteen sections here | folder diff against the merge base: 1 insertion, 1 deletion, no heading | description out of date |
| C02 | Tau Ceti realises §§1.1–1.6 | `HermitianBundle` directory at the pin (Basic, Dual, Prod, BaseChange, Degree); 0 occurrences of the name in the README | yes |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.14 | no other roadmap (its *Needs:* cites §1.7, §1.12, Mathlib and Tau Ceti only) | n/a | n/a | the change alters no *Needs:* line |

- Previous review (needs changes; R01–R03, C01–C05, N01–N04): R01, R02 and R03 repaired, since the sections and the docstring bullet they concern are no longer in this folder; C01–C04 and N01–N02 fell away with that text; C05, N03 and N04 lie in untouched text and are carried as C02, N01 and N02.
- Source locators: 1 checked against the text (Faltings, §3, p. 354, with p. 356 for the locator it replaces). The Deligne and Szpiro locators of the same sentence are unchanged and were not re-read.
- Seeded sample: none of the fifteen targets lies in changed text or in text the change affects; none was re-verified.
- Library declarations opened at the pins (the *Needs:* line of 1.14): Tau Ceti `arakelovLogHeight`, `arakelovMulHeight_eq` (`NumberTheory/Height/Arakelov/Basic.lean`), `logHeight_le_arakelovLogHeight`, `arakelovLogHeight_le_mul_log_natCard_add_logHeight` (`Arakelov/Comparison.lean`); Mathlib `Projectivization.logHeight`, `absNorm_mul_finprod_finitePlace_eq_one`, `mulHeight_smul_eq_mulHeight`.
- Cross-roadmap citations: the change adds none; no README of the pull request's other folders at this head cites a section of this roadmap that it lacks (the one new citation is of §§1.1–1.15).
- Dependency check: `depcheck: 38 roadmaps, 150 edges, 0 problem(s)`; no upward edge, no cycle.
- Automatic checks: all passed. `Suggested.lean` elaborates with no output; it declares nothing, so there was no declaration to probe.
- Record: 6 layers at the merge base, all kept with their titles; no item removed. The whole pull request merges cleanly with `main` (df213dd); the other open pull requests that change this folder (#3027, #5417, #6719) have no fixed order, as the merge-order block says.

Overlap check: read SlopesOfHermitianVectorBundles (main), FaltingsFinitenessAndIsogenyTheorems (main), ArakelovGeometryAndAbelianHeightsPartII (this head) and SingularHermitianMetricsAndL2Methods (this head and the branch's tip); nothing shared at this head: the slope theory stays with SlopesOfHermitianVectorBundles and good metrics with SingularHermitianMetricsAndL2Methods, each on `main`.

Source independence: changed passages only; 1 passage compared with 1 source (Faltings 1983, p. 354), none shared (the changed text is a locator). Arrangement not compared: the change adds, removes and reorders no layer.

Research link: the roadmap states Faltings heights and their finiteness (Faltings 1983; Deligne 1985; Faltings–Chai 1990; Raynaud 1985) with Bost's lower bound and the Gaudron–Rémond period estimates, the inputs of the isogeny theorems consumed by FaltingsFinitenessAndIsogenyTheorems. Rests on the README's sources and Downstream section.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- The branch tip is 750d48d, five commits past the head reviewed; this folder is identical there. At that tip SingularHermitianMetricsAndL2Methods (README lines 2497, 2536) cites ArakelovGeometryAndAbelianHeights §§5.1a–5.1d, which this folder does not contain.
