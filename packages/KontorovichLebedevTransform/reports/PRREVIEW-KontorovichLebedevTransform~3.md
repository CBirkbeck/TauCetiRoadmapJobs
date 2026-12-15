# Review of KontorovichLebedevTransform (pull request #6135 at 846c035)

**Verdict:** accepted

**Summary.** Accepted: the one small correction of the previous review is applied in the README, the Lean docstring and the description, and the Check added with it (`ν = 0`, `p = 2`) was recomputed and agrees to the digits printed. There are no findings, no small corrections and no format notes. The human reviewers are left the unread books, among them the page of Yakubovich on which the README reports an error.

## Previous findings

- C01 (small correction; the previous report had no finding) — repaired: "the norm limit fails for `−1 < ν < 0`, and at `ν = 0` for `p = 1`" in the Inversion bullet of 8.1, in the docstring of `tendsto_lebedevSkalskayaRegularizedInverse` and in the description; the negative-control Check now says "At `ν = 0`, `p = 1`".

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 8.1 new Check, `ν = 0`, `p = 2` | `f = y·1_{(0,1)}`, closed form of `I^{Re}_ε 𝓚^{Re} f`, norm in `L_{0,2}` at `ε = 0.1, 0.02, 0.01, 0.005` | `0.28417`, `0.13584`, `0.09694`, `0.06887`; README `0.2842`, `0.1358`, `0.0969`; ratio `≈ ε^{1/2}` | agrees; no counterexample | none |
| 8.1 negative control, `ν = 0`, `p = 1` | same `f`, `ε = 0.1, 0.02, 0.005` | `0.57496`, `0.46402`, `0.41587`; lower bound `(sin ε/ε)·1.21958/π → 0.388` | norm does not tend to `0` | none |
| 8.1 negative control, `−1 < ν < 0`, every `p ≥ 1` | `I f(x) ≈ A x^ε` at `0`, `A = 0.038755`, `0.0077635`, `0.0038820` at `ε = 0.1, 0.02, 0.01` (`= sin ε·1.21958/π`) | `∫₀ x^{(ε+ν)p−1} dx = ∞` iff `ε ≤ −ν`; `f ∈ L_{ν,p}` iff `ν > −1` | agrees with "once `ε ≤ −ν`" | none |
| 8.1 inversion, `0 < ν < 1/2` (Check in `L_{1/4,1}`) | same `f`, `ε = 0.1, 0.01` | `0.31155`, `0.06262`; README `0.3116`, `0.0626` | agrees | none |
| `tendsto_lebedevSkalskayaRegularizedInverse` (Lean; docstring changed) | binders against README | `(hν₀ : 0 < ν) (hν : ν < 1/2) (hp : 1 ≤ p)`, measure `powerMeasure (ν p − 1)`; README `0 < ν < 1/2`, `p ≥ 1` | same generality; statement unchanged | none |

The rows for the untouched statements stand as in the previous review, of `e48f169`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Exact supplier contracts (heading now a link) | FourierTransformPositivityInversionAndClassicalPairs §2.4 | yes (main) | yes | the ratio pair, transform of `sin(πa)/(2(cosh πx + cos πa))` for `|a| < 1`; the link target exists |
| Exact supplier contracts (heading now a link) | MellinTransformOnWeightedSpaces §4.2 | yes (main) | yes | the transform on `X²_c` with Plancherel identity and surjectivity, the unitary map consumed; the link target exists |
| 8.1 | SpecialFunctionsBessel §2.2 | yes (main) | yes | as in the previous review; the *Needs:* line is unchanged |

- Source locators checked against the text: 0 (the diff adds none; the sampled target 8.1 cites Yakubovich p. 178, not readable).
- Library declarations opened at the pin: none new; the diff changes no library citation.
- Cross-roadmap citations resolved: 3 rows above; both suppliers whose headings became links are on main, and the two link targets exist.
- Dependency check: `depcheck: 33 roadmaps, 128 edges, 0 problem(s)`; no UPWARD or CYCLE line. The roadmap is not in the merge order yet and is placed after its last supplier.
- Elaboration: `Suggested.lean` elaborates with 22 `sorry` warnings, the `#check` output and nothing else; only a docstring changed.
- Nothing outside the folder is changed by the pull request against main.
- Pull request text: the Yakubovich bullet of "Source issues found" carries the corrected range; "Suppliers on main" is true of all four suppliers it lists; FourierCosineSineAndHankelTransforms is still open, as stated.

Overlap check: read MehlerFockAndOtherIndexTransforms, FourierCosineSineAndHankelTransforms, MellinTransformOnWeightedSpaces; owners as in the previous review (`K_{iτ}` and the transform here, cosine inversion in FourierCosineSineAndHankelTransforms §1.2, the `L²` Mellin transform in MellinTransformOnWeightedSpaces §4.2); nothing has two owners.

Source independence: changed passages only; 0 passages compared with 0 sources (the changed sentences and the new Check are the roadmap's own computation; Yakubovich p. 178 is not readable); largest share Yakubovich, 31 of 71 locators as before; neither text nor table of contents could be read; the diff adds, removes and reorders no layer.

Research link: Lebedev's inversion theorem (5.1) is the transform pair DLMF 10.43.30–10.43.31, which cites Lebedev (1965); Layers 2, 5.2, 6 and 8 are the `L_{ν,p}` and `L²` theory the README attributes to Yakubovich (1996); the open roadmap MehlerFockAndOtherIndexTransforms uses Layers 1–2. Rests on the README and DLMF §10.43.

## Not verifiable

- Yakubovich, *Index Transforms* (1996), p. 178: that Theorem 6.3 prints `−1 < ν < 1/2`, and that its proof uses a bound `|R̂(x, t, ε)| < C` with a factor `1 + cos 2ε + t sin 2ε`; the book is not legally readable, so these two sentences about the source rest on the author. The failure of the norm limit for `−1 < ν < 0` and at `ν = 0`, `p = 1` is computed above.
- The other locators of Yakubovich, Sneddon, Lebedev, Oberhettinger and Davies: unverified, as in the previous review.

Automatic checks set aside as false positives: the section comment "Mathlib and Tau Ceti suppliers named in the README" of `Suggested.lean` was reported as having no declaration under it; it heads the `#check` lines that pin library declarations.

## Source issues

- none

## For the human reviewers

- Not tested: Yakubovich's *Index Transforms* has the largest share of the locators (31 of 71) and Sneddon the next (27); neither text nor table of contents was readable, so wording and arrangement were not compared with them.
- Licence: the README's "Prior formalization" section says the author's project lean-SFIT (Apache 2.0, commit `33d8c89`) states the same targets; `Suggested.lean` was not compared with it.
- Not tested: README 8.1 and the description report an error in Yakubovich, Theorem 6.3, p. 178 (range `−1 < ν < 1/2`, bound on `R̂`). The mathematics was recomputed; what the page prints was not read, so no errata entry is recorded.
