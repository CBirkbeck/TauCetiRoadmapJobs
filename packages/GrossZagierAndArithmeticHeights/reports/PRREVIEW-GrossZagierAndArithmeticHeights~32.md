# Review of GrossZagierAndArithmeticHeights (pull request #7284 at c72263e)
**Verdict:** accepted

**Summary.** An incremental re-review of the 32 lines changed since `5d4d636`: accepted. The four findings of the previous review are repaired: §6.2 now cites Mathlib's Mellin transform, §6.27 reaches its half-plane `Re(s) > k+1/2` through the self-pair series and Cauchy–Schwarz, §5.6 cites the Eisenstein residue, and §3.1 cites the GL₂ local factor and its functional equation; each newly cited section was read at this head and states what is used. There are two small corrections and one format note, none blocking, and nothing is left for a human to decide.

## C01 — The Dependencies paragraphs of Layers 0, 3, 4 and 6 no longer list what the Needs lines of those layers cite

Each of these paragraphs says it lists "the direct external interfaces used above", and a reader who takes the paragraph as the layer's supplier list misses the sections this change added. Compared with the Needs lines at this head: Layer 0 (line 489) lacks AutomorphicLFunctionsAndLocalFactors §AL.3.6.1, which §0.8 now cites; Layer 3 (line 1247) lacks §§AL.1.3.1, AL.1.3.4, AL.2.1.4 and AL.2.1.5, which §3.1 cites; Layer 4 (line 1407) lacks §§AL.3.3.8 and AL.3.3.9, which §4.3 now cites; Layer 6 (line 2895) lacks §AL.3.3.8 (cited by §6.27) and Mathlib `mellin` and `mellin_hasDerivAt_of_isBigO_rpow` (cited by §6.2), and still lists AnalyticNumberTheoryPartII §§5.3g and 5.3h, which no Needs line of Layer 6 cites. Layers 5 and 6 each gained a separate sentence for the sections added (§§AL.3.5.1–AL.3.5.2, §AL.3.6.4), which is enough there.

Smallest change: add the missing ids to the four paragraphs, and either add §§5.3g and 5.3h to the Needs lines of the Layer 6 sections that use the self-dual measures and adelic Schwartz spaces (§6.7, §§6.22–6.23) or drop them from the paragraph.

## C02 — The Needs line of §6.27 still lists two sections that its rewritten outline does not use

The outline of §6.27 (line 2152) now runs through §AL.4.2.4 (the shift), §AL.3.6.4 (the self-pair series) and the ideal-count bound. The Needs line (2156) keeps §§AL.3.3.8 and AL.3.5.3 from the earlier route: the Satake bound is no longer an input (the self-pair coefficients dominate `|λ(n)|²` directly), and the unfolding is not used at all. They put two edges into the prerequisite graph that the section does not need; removing them from the line, or saying in the outline what each is for, would make the two agree.

## N01 — Two citations of AutomorphicLFunctionsAndLocalFactors are still written without the roadmap or without the sign

The outline of §8.13 (line 4762) writes `§AL.3.6.4` with no roadmap named, and the supplier table row at line 5493 writes `AL.0.2` and `AL.4.2` without `§`, beside the signed ids this change put in the same row.

## Previous findings

- R01 — repaired: the Needs line of §6.2 reads "Mathlib `MeasureTheory.integral`, `mellin` and `mellin_hasDerivAt_of_isBigO_rpow` for Mellin transforms and their differentiation"; both exist in `Mathlib/Analysis/MellinTransform.lean` at the pin.
- R02 — repaired: the outline of §6.27 reads "Apply Cauchy–Schwarz with the self-pair series of AutomorphicLFunctionsAndLocalFactors §AL.3.6.4, convergent in the unitary half-plane Re(s)>1", and the Needs line lists §AL.3.6.4. Two leftover ids: C02.
- R03 — repaired: the Needs line of §5.6 cites "§§AL.3.1.4, AL.3.5.1–AL.3.5.3 and AL.3.6.4", and the Layer 5 Dependencies open with a sentence naming §§AL.3.5.1 and AL.3.5.2.
- R04 — repaired: the Needs line of §3.1 cites "§§AL.1.3.1, AL.1.3.4, AL.2.1.4 and AL.2.1.5 for additive-character normalization, Gauss sums, and the standard GL₂ factor and its functional equation".
- C01 — repaired: the outline of §0.8 uses §§AL.3.2.3 and AL.3.3.1 "for the local factor comparison and §AL.3.6.1 for continuation"; §AL.3.6.1 is on the Needs line.
- C02 — repaired: the Needs line of §4.3 cites "§§AL.3.2.3, AL.3.3.8, AL.3.3.9 and AL.3.3.11 (the last for tempered pairs)".
- C03 — not repaired: the Layer 6 Dependencies paragraph still lists AnalyticNumberTheoryPartII §§5.3g and 5.3h with no Needs line citing them and still omits §AL.3.3.8; written again, with the other layers, as C01.
- N01 — partly repaired: every `AL.2.2.4` and `AL.2.2.5` now carries `§`, and the outline of §6.27 names the roadmap; the outline of §8.13 does not (N01).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §6.27 absolute convergence for `Re(s) > k+1/2` (outline changed) | Cauchy identity at an unramified prime; Steinberg at `p`; margin `σ = 1+δ`; `k = 1` | `b(p^k) = Σ_λ|s_λ|² ≥ |λ(p^k)|²`; `p^(−k) ≤ b(p^k)`, `b(p)=1+p^(−1)`; `σ′=1+δ/2` needs `ε < 3δ/4`; half-plane 3/2 | route as cited proves the stated half-plane | C02 (leftover ids only) |
| §0.8 genus-character factorization (outline changed) | `D=−7`, `p=2`; `k=2, s=2`; AL.3.6.1 with `n=2, m=1` | `ε₁(2)+ε_(−7)(2) = 2`; exponents `2s−2k+1 = 1`; completed pair function entire for `n≠m` | Checks true; continuation now cited | none |
| §5.6 Petersson pairing as local product (sample; Needs changed) | AL.3.5.2 at `n=2, η=1, g=1`; cst Proposition 2.1 | residue at 1 is `κΦ̂(0)/2`; cst line 866–867 gives `2L(1,σ,ad)L(2,1_F)⁻¹∏α_v`, page 14 | statement agrees with source; residue supplied | none |
| §3.1 Whittaker and cusp bounds (Needs changed) | `p=2, a=4, b=2, k=2`; AL.2.1.5 at `n=1` | bound `−(2/2)(4−4)+1 = 1`; AL.2.1.5 reduces to the rank-one equation, AL.1.3.4 gives `|𝔤|=1` | inputs of the local Fourier expansion now cited | none |
| §4.3 normalized toric form (Needs changed) | complementary series `0<β<1/2`, unramified and a ramified twist | AL.3.3.8: `|α₁/α₂| = q^(2β) < q`, pole of the self-pair at `s=2β<1`; twist leaves `π×π^∨` unchanged | `L(1,π_v,ad)` finite from the cited sections | none |
| §6.2 Mellin finite part (Needs changed) | `f = e^(−t)` in `mellin_hasDerivAt_of_isBigO_rpow` | `mellin f = Γ(s)`, derivative `∫ log t·e^(−t)t^(s−1)dt = Γ′(s)`, for `0 < Re s` | Mathlib statement is the differentiation used | none |

The rows of the previous review for untouched statements stand as in the previous review, of `5d4d636`.

Supplier citations of the changed sections, each resolved at this head:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.8 | AnalyticNumberTheoryPartI §§2.8, 2.10 and 2.25 | yes | yes | untouched on the changed line |
| 0.8 | AutomorphicLFunctionsAndLocalFactors §AL.3.2.3 | yes | yes | local Rankin–Selberg factor |
| 0.8 | AutomorphicLFunctionsAndLocalFactors §AL.3.3.1 | yes | yes | factors under induction |
| 0.8 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.1 | yes | yes | continuation; entire for `n≠m` |
| 3.1 | AutomorphicLFunctionsAndLocalFactors §AL.2.2.5 | yes | yes | normalized newvector |
| 3.1 | GL2AutomorphicRepresentationsAndTransfer R16.2.1 | yes | yes | untouched |
| 3.1 | AutomorphicLFunctionsAndLocalFactors §AL.1.3.1 | yes | yes | ε and γ of a character, ψ normalization |
| 3.1 | AutomorphicLFunctionsAndLocalFactors §AL.1.3.4 | yes | yes | local Gauss sum, `𝔤·conj 𝔤 = 1` |
| 3.1 | AutomorphicLFunctionsAndLocalFactors §AL.2.1.4 | yes | yes | standard local factor, twist rule |
| 3.1 | AutomorphicLFunctionsAndLocalFactors §AL.2.1.5 | yes | yes | Godement–Jacquet functional equation, ε a monomial |
| 3.1 | ModularCurvesPartII §§4.1–4.8 | yes | yes | untouched |
| 3.1 | NeronModelsAndSemistableAbelianVarieties R11.1 | yes | yes | untouched; Layer 1 on main: Néron mapping property (1.1), invariant-differential lattice (1.11) |
| 3.1 | SchemeAndStackFoundations §2.20 | yes | yes | untouched; relative dualising modules and the Cohen–Macaulay curve comparison |
| 3.1 | SchemeAndStackFoundations §§0.17–0.18 | yes | yes | untouched; Cohen–Macaulay modules (0.17) and schemes (0.18) |
| 3.8 | AutomorphicLFunctionsAndLocalFactors §§AL.3.1.4, AL.3.6.4 | yes | yes | untouched |
| 3.8 | AutomorphicLFunctionsAndLocalFactors §AL.2.2.5 | yes | yes | sign added only |
| 3.8 | NeronModelsAndSemistableAbelianVarieties Layer 1 | yes | yes | untouched |
| 3.8 | JacobianChallenge Layers E–F | yes | yes | untouched |
| 4.3 | AutomorphicLFunctionsAndLocalFactors §AL.3.2.3 | yes | yes | |
| 4.3 | AutomorphicLFunctionsAndLocalFactors §AL.3.3.8 | yes | yes | exponent bound at unramified places |
| 4.3 | AutomorphicLFunctionsAndLocalFactors §AL.3.3.9 | yes | yes | block formula for the self-pair, ramified included |
| 4.3 | AutomorphicLFunctionsAndLocalFactors §AL.3.3.11 | yes | yes | tempered case, as the line now says |
| 4.4 | AutomorphicLFunctionsAndLocalFactors §AL.2.2.4 | yes | yes | sign added only |
| 4.6 | AutomorphicLFunctionsAndLocalFactors §AL.2.2.5 | yes | yes | sign added only |
| 4.7 | AutomorphicLFunctionsAndLocalFactors §AL.2.2.5 | yes | yes | sign added only |
| 4.7 | AutomorphicLFunctionsAndLocalFactors §§AL.3.1.4, AL.3.2.3, AL.3.3.6 | yes | yes | untouched |
| 5.6 | AutomorphicFormsOnReductiveGroups §4.2 | yes | yes | untouched |
| 5.6 | AutomorphicLFunctionsAndLocalFactors §AL.3.1.4 | yes | yes | |
| 5.6 | AutomorphicLFunctionsAndLocalFactors §AL.3.5.1 | yes | yes | mirabolic Eisenstein series |
| 5.6 | AutomorphicLFunctionsAndLocalFactors §AL.3.5.2 | yes | yes | residue `κΦ̂(0)/n` at `s=1` |
| 5.6 | AutomorphicLFunctionsAndLocalFactors §AL.3.5.3 | yes | yes | unfolding |
| 5.6 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.4 | yes | yes | adjoint value finite and nonzero |
| 5.6 | GL2AutomorphicRepresentationsAndTransfer R16.1/iwasawa-cartan | yes | yes | that roadmap's own label; untouched |
| 6.2 | AutomorphicSpectralTheory §§0.39–0.45 | yes | yes | untouched |
| 6.27 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.4 | yes | yes | `Σ b(k)k^(−s)` converges absolutely on `Re(s)>1`, `b ≥ 0` |
| 6.27 | AutomorphicLFunctionsAndLocalFactors §AL.4.2.4 | yes | yes | shift of centre |
| 6.27 | AutomorphicLFunctionsAndLocalFactors §AL.3.3.8 | yes | yes | not used by the outline (C02) |
| 6.27 | AutomorphicLFunctionsAndLocalFactors §AL.3.5.3 | yes | yes | not used by the outline (C02) |
| Layer 3 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.3.1.4, AL.3.6.4; §AL.2.2.5 | yes | yes | incomplete (C01) |
| Layer 4 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.3.1.4, AL.3.2.3, AL.3.3.2, AL.3.3.6, AL.3.3.11; §AL.2.2.4; §AL.2.2.5 | yes | yes | incomplete (C01) |
| Layer 5 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.3.5.1 and AL.3.5.2 | yes | yes | new sentence |
| Layer 6 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.3.6.4 | yes | yes | new sentence; paragraph incomplete (C01) |

- Source locators checked against the text: 1 (CST Proposition 2.1 and (2.2), cst line 866–867, on the page the README gives). Of the seeded sample only §5.6 lies in changed text; the other fourteen targets are untouched and were not re-read.
- Library declarations opened at the pin: `mellin` and `mellin_hasDerivAt_of_isBigO_rpow` in `Mathlib/Analysis/MellinTransform.lean`.
- Cross-roadmap citations resolved: the 9 section ids the change adds (AL.1.3.4, AL.2.1.4, AL.2.1.5, AL.3.3.8, AL.3.3.9, AL.3.5.1, AL.3.5.2, AL.3.6.1, AL.3.6.4), each read at this head, and the 20 other ids on the changed lines, each found under its heading.
- Record: 0 headings removed, 0 added; no layer or item removed or renumbered; `Suggested.lean` unchanged; `metadata.toml` has `core = true`. Fingerprints: the 171 units of this folder are recorded and read as editorial; the change to each is in citation lists, outlines and Dependencies paragraphs, with no hypothesis or conclusion changed.
- Dependency check: `depcheck: 55 roadmaps, 225 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`. The worker's automatic checks all passed.
- Elaboration of `TauCetiRoadmap/GrossZagierAndArithmeticHeights/Suggested.lean`: one warning, `declaration uses sorry` (line 43). The one-tactic probe was not repeated: the change touches no declaration.
- The pull request's title and description were read against this folder at the head: no sentence is contradicted, and the folder's change (whole-layer citations replaced by sections) is what the first bullet describes. Every file the pull request changes outside this folder lies in a roadmap folder that has a review of its own, or is its fingerprint record.
- Overlap check: read HeegnerPointEulerSystems, GrossZagierAndArithmeticHeightsPartII, ModularIwasawaMainConjectures; nothing shared. The other open pull request that changes files of this pull request conflicts in other folders only, and the description states the order.

Source independence: changed passages only: 32 changed lines, lists of supplier sections and two outlines in the roadmap's own words, read beside 1 source (cst) at the locator checked, none shared; largest share gz86, 146 of about 260 locator lines; contents not compared (no layer added, removed or reordered).

Research link: the README's summary and sources: the Gross–Zagier formula (Gross–Zagier 1986), its extension to Shimura curves over totally real fields (Yuan–Zhang–Zhang 2013) with explicit constants (Cai–Shu–Tian 2014), the Waldspurger period formula (Waldspurger 1985) and the anticyclotomic p-adic formula of Bertolini–Darmon–Prasanna (2013).

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources: Gross–Zagier, Invent. Math. 84 (1986), and Yuan–Zhang, Annals of Math. 187 (2018), venues read on the first pages of the cached texts; Yuan–Zhang–Zhang, Princeton University Press (2013), as the README gives it.

## Not verifiable

- Ownership against open pull requests: the change adds no object, so no search was made.

## Source issues

- none

## For the human reviewers

- none
