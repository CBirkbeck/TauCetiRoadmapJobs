# Review of TightBindingCoherenceConstant (pull request #5259 at 6682c91)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired. §2.1 now has a target saying that `chainSpectralGap N` is the gap between the two largest eigenvalues of `P_N` for `2 ≤ N`, stated in `Suggested.lean` against Tau Ceti's path spectrum; it was recomputed for `N = 1, …, 7` and is true, and the file elaborates with `sorry` as its only warning. There is one small correction (the description does not mention the new target) and no format note. The two questions for the human reviewers (scope, the Apache-2.0 reuse) stand as before.

## C01 — The description's list for Layer 2 leaves out the new target and the new import

The description lists Layer 2 as "`chainSpectralGap_pos`, `chainSpectralGap_four`, the `massConstantSq` values and sign, …". This head adds `chainSpectralGap_eq_adjSpectrum_gap` to §2.1 and to `Suggested.lean`, which now imports `TauCeti.Combinatorics.SimpleGraph.PathGraph.AdjSpectrum`; a reader of the description does not learn that the eigenvalue reading of the path gap is a target. Add the name to the Layer 2 bullet, for instance "`chainSpectralGap_eq_adjSpectrum_gap` (the gap between the two largest eigenvalues of `P_N`, for `2 ≤ N`), `chainSpectralGap_pos`, …".

## Previous findings

- R01 — repaired: §2.1 now reads "for `2 ≤ N` there are `l₁, l₂` in `(pathGraph N).adjSpectrum` … and `l₁ − l₂ = chainSpectralGap N`", and `chainSpectralGap_eq_adjSpectrum_gap` states it in `Suggested.lean`.
- C01 — repaired: §2.4 now reads "That ratio follows from the two identities of `TightBindingAlphaModel` §5.3 for the maximal-current state", with "`2 ≤ d`" beside "nonzero hopping".
- C02 — repaired: the source line of §1.1 cites `MaxCurrentState/Variances.lean` (`uncertaintyRatio_sq_eq`) and says the value at `d = 4` "is computed from `Real.cos_pi_div_five`"; the file is in the references.
- C03 — repaired: the description now reads "with `C_N(d)` tending to `√(π²/3 − 2)`".
- N01 — repaired: the references give "paths at commit `7e0bd142f6`, 2026-12-10".
- N02 — repaired: the Conventions say "The subscript in `C_N(d)` is a label, not a parameter".

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 2.1 `chainSpectralGap_eq_adjSpectrum_gap` | `N = 0, 1` (excluded), `N = 2, …, 7` | `N=0`: empty spectrum, no `l₁`; `N=1`: spectrum `{0}`, erase empty, no `l₂` (closed form 2); `N=2`: `1, −1`, both sides 2 | true; `2 ≤ N` needed | none |
| same, larger `N` | `N = 3, 4, 5, 6, 7` | top two `√2, 0`; `φ, φ−1`; `√3, 1`; `1.80194, 1.24698`; `1.84776, 1.41421`; `λ₁−λ₂` = closed form: `1.41421, 1, 0.73205, 0.55496, 0.43355` | true | none |
| same: does it determine `l₁ − l₂`? | wrong models: `l₂ = l₁`, `l₂` the third value | `l₁` is the maximum (member and upper bound); `l₂` the maximum after erasing one copy; values simple, so `l₂ = l₁` fails membership in the erased multiset | unique pair | none |
| 1.1 source line, values at `d = 4` | `θ = π/5` | `cos² = ((1+√5)/4)² = (3+√5)/8 = 0.65451`; `sin² = (5−√5)/8 = 0.34549`; sum 1 | true | none |
| 1.1 source line, `uncertaintyRatio_sq_eq` | physlib at `7e0bd142f6` | hypotheses `T.t ≠ 0`, `2 ≤ T.N`; right side `2(N−1)/((N+1)cos²θ)·(((N+1)²+2)/6·sin²θ−1)`, the README's closed form | as cited | none |
| 2.4 ratio from the two identities | maximal-current state, `2 ≤ d`, `a t ≠ 0` | `(2\|a t\|cos θ)² / (4·C²·(a t cos θ)²) = 1/C²`; `cos θ_d > 0` for `d ≥ 2` | true | none |

The rows for the untouched statements stand as in the previous review, of `0e303af`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | GraphSpectra (Tau Ceti `SimpleGraph.adjSpectrum_pathGraph`) | yes, `TauCeti/Combinatorics/SimpleGraph/PathGraph/AdjSpectrum.lean`; GraphSpectra is on main | yes: `adjSpectrum = (Multiset.range n).map (2 cos(π(j+1)/(n+1)))` | now used by the new target |
| 2.1 | GraphSpectra (Tau Ceti `SimpleGraph.largestEigenvalue_pathGraph_four`) | yes, same file | yes: equals `Real.goldenRatio` | used for `chainSpectralGap 4 = 1` |
| 2.4 | TightBindingAlphaModel §5.3 (consumer pointer, open head) | yes | yes: first bullet states `\|⟨ψ\|J\|ψ⟩\| = maxCurrent t a d` and `Var H · Var X = C_N(d)² (a t cos θ_d)²` for `2 ≤ d` | `maxCurrent = 2\|a t\|cos(π/(N+1))` is in OpenTightBindingChain, Conventions |

- Source locators checked against the text: 1 in the changed passages (`uncertaintyRatio_sq_eq` in physlib `MaxCurrentState/Variances.lean`, read at commit `7e0bd142f6`, which resolves).
- Library declarations opened at the pin: `SimpleGraph.adjSpectrum` (`TauCeti/Combinatorics/SimpleGraph/Spectrum.lean`, a `Multiset ℝ`), `SimpleGraph.adjSpectrum_pathGraph`, `SimpleGraph.largestEigenvalue_pathGraph`, `SimpleGraph.largestEigenvalue_pathGraph_four` (`PathGraph/AdjSpectrum.lean`). The pin has the largest eigenvalue of the path and no second one, so the new target duplicates nothing.
- Cross-roadmap citations resolved: 3 (table above), TightBindingAlphaModel and OpenTightBindingChain at their open heads.
- Elaboration: `Suggested.lean` elaborates, 23 `sorry` warnings and nothing else; no `set_option`, no sorried data, no section variables; the new signature agrees with the sentence of §2.1.
- One-tactic probe: the new theorem needs the spectrum, the strict monotonicity of the cosine and a multiset argument; it is not padding. The other statements are unchanged.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changed outside the folder.
- Overlap check: read TightBindingAlphaModel, OpenTightBindingChain, StaggeredMassBipartiteLattices; `theta`, `coherenceConstantSq`, `chainSpectralGap` and the mass constant are owned here, and TightBindingAlphaModel cites them as the supplier's; nothing else shared.
- Source independence: changed passages only; 3 passages compared with 1 source (physlib, `Variances.lean`), none shared beyond the closed formula; largest share physlib, 4 of 5 source lines; no layer added, removed or reordered, so the arrangement was not compared again. Brouwer–Haemers could not be read.
- Research link: none found in refereed literature. The constant is the uncertainty ratio of the maximal-current state of the open tight-binding chain as formalised in physlib (Nava-Hernandez, 2026); the path spectrum is Brouwer–Haemers (2012) §1.4.4. Rests on the README's sources and the physlib files read.

## Not verifiable

- Brouwer–Haemers, *Spectra of Graphs*, §1.4.4, p. 9: paywalled, no legal copy obtained; the fact cited is the Tau Ceti theorem `SimpleGraph.adjSpectrum_pathGraph`, which was opened.
- The description's sentence that two Tau Ceti pull requests implement Layers 1–2: the pinned Tau Ceti has none of these declarations, and unmerged work was not read.

Automatic checks set aside as false positives: the README's backticked `mandelstamTammRatio_maxCurrentState` was read as a declaration this roadmap claims, because it begins with the roadmap's own `mandelstamTammRatio`; it is a physlib lemma, cited as a source in §2.4 and the references.

## Source issues

- none

## For the human reviewers

- **Scope.** The only sources for the constant are six files of physlib's `PhyslibAlpha/` by one author (2026); no refereed text stating the results on `C_N(d)` was found. Its named consumer is the open roadmap `TightBindingAlphaModel`, by the same author.
- **Licence.** `Suggested.lean` follows physlib (Apache-2.0) lemma for lemma with other names; `coherenceConstantSq` has the same right-hand side as `uncertaintyRatio_sq_eq` (`MaxCurrentState/Variances.lean`), and `mandelstamTammRatio` shares its name with `Current/MandelstamTamm.lean`.
- **Not tested.** Brouwer–Haemers §1.4.4 was not read (paywalled); it carries one of the five source lines, so the wording and arrangement checks ran against physlib only.
