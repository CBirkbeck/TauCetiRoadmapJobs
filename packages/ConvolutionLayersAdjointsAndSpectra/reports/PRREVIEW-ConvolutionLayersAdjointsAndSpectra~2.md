# Review of ConvolutionLayersAdjointsAndSpectra (pull request #3422 at d7844bf)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 17 lines changed since `591adc9`: the three remarks of the previous review (the Check of 4.3, the sentence on Mathlib's convolution, the form of `Suggested.lean`) are repaired, the repaired Check was recomputed, and the file still elaborates with `sorry` as its only warning. One small correction remains, in the rewritten scope sentence, and it does not block. Left for a human, as before: the scope (five results proved here with no refereed source stating them), the Goodfellow–Bengio–Courville locators, and the credits to four outside Lean repositories.

## C01 — The product of `AddMonoidAlgebra` is not single-channel either

In Scope and ownership (lines 555–556) the rewritten sentence ends "the product of `AddMonoidAlgebra` is single-channel and unstrided". At the pin, `AddMonoidAlgebra R M` asks only `[Semiring R]` (`Mathlib/Algebra/MonoidAlgebra/Defs.lean`, line 64), so with `R` the ring of `C × C` real matrices and `M = ZMod n × ZMod n'` its product is `(f * g)(x) = Σ_(a + b = x) f(a) g(b)` with matrix products: a convolution of matrix-valued kernels with `C` input and `C` output channels. The sentence now corrects this point for `MeasureTheory.convolution` and repeats it for the other definition.

The ownership is unaffected: that product composes kernels with equal channel counts, has no stride, no padding and no action on images with `O ≠ C`, and Mathlib states no symbol, spectrum or operator norm for it. Smallest change: "the product of `AddMonoidAlgebra` has coefficients in one semiring (square matrices at most) and is unstrided and unpadded".

## Previous findings

The previous report had no finding (R); its two small corrections and its format note are accounted for here.

- C01 (previous) — repaired: "at the indicator of a position chosen by `q` windows the bound with `L = q` is an equality" (README line 527); recomputed below.
- C02 (previous) — repaired: "`MeasureTheory.convolution` is vector-valued through a continuous bilinear map, so it can carry channels, but it is unstrided and unpadded" (lines 553–555); the same sentence keeps "single-channel" for `AddMonoidAlgebra`, see C01.
- N01 (previous) — repaired: `namespace TauCetiRoadmap.ConvolutionLayersAdjointsAndSpectra`; the docstring says "This file is not the roadmap; the definitive document is `README.md`" and that every headline is stated.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 4.3 second Check (rewritten) | windows `{1},{1},{2}`; `{1},{1},{1}`; `κ` empty | `q=2`, indicator of `1`, `y=0`: `1+1+0 = 2 = 2·1`; indicator of `2`: `1 < 2`, no longer claimed; `q=3`: `3 = 3·1`; `κ=∅`: `q=0`, `0 = 0·1` | true | none |
| 4.3 `lipschitz_maxPool` (cited by the Check) | same windows, against the proof route | intermediate bound `Σ_i #{k : i ∈ S k}(x i − y i)²`: `2` at position `1`, `1` at position `2`; least `L` is `2 = q` | true, Check agrees with theorem | none |
| Scope sentence on `MeasureTheory.convolution` | definition at the pin, `Mathlib/Analysis/Convolution.lean:401` | `f : G → E`, `g : G → E'`, `L : E →L[𝕜] E' →L[𝕜] F`, value `∫ L (f t) (g (x − t))`: vector-valued, no stride or padding; file has pointwise `eLpNorm` bounds (lines 537–562), no operator norm | true | none |
| Scope sentence on `AddMonoidAlgebra` | `R = Matrix (Fin 2) (Fin 2) ℝ`, `M = ZMod 2` | `(f*g)(0) = f(0)g(0) + f(1)g(1)` with `2 × 2` matrix products: two channels in, two out | "single-channel" inaccurate | C01 |
| `Suggested.lean` namespace and docstring | all 23 elaborated signatures under the new namespace | every name is `TauCetiRoadmap.ConvolutionLayersAdjointsAndSpectra.*`; binders and statements unchanged (e.g. `lipschitz_maxPool`: `[Fintype ι] [DecidableEq ι] [Fintype κ] (S : κ → Finset ι)`) | unchanged statements | none |

The rows for the untouched statements stand as in the previous review, of `591adc9`.

- Source locators checked against the text: 0 this round; no changed passage carries a locator (the Check of 4.3 belongs to a result marked as proved here), so the seeded sample falls outside the change.
- Library declarations opened at the pin: `MeasureTheory.convolution` (`Mathlib/Analysis/Convolution.lean:401`), `eLpNorm_convolution_integrand_le` (same file, line 537), `AddMonoidAlgebra` (`Mathlib/Algebra/MonoidAlgebra/Defs.lean:64`, product at line 497).
- Cross-roadmap citations: the diff adds or changes none; the new namespace is used by no other roadmap's `Suggested.lean` on main or at an open head.
- Overlap check: read NormalizationLayersAndScaleInvariance, SoftmaxCrossEntropyAndAttention, EquivariantLayersAndConvolutionalNetworks, RobustnessCertificates, LaxEquivalenceAndFiniteDifferenceSchemes, Neuromanifolds; nothing shared (unchanged from the previous review; the diff touches no ownership statement about another roadmap, and no open pull request changes this roadmap or drops an id it cites).
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: exit 0, 11 `sorry` warnings, nothing else; single `import Mathlib`, no `set_option`. No file changed outside the folder.
- Pull request text: title and description read against this head; no sentence is contradicted (11 theorems, 12 definitions, `import Mathlib` only, no supplier), and the change since `591adc9` alters nothing they describe.
- Headline theorems: 1.1–1.3, 2.1–2.3, 3.1–3.2, 4.1–4.3, all stated, as in the previous review; the diff changes no statement, so the one-tactic probe was not rerun.

Source independence: changed passages only; 3 passages compared (the Check of 4.3, the scope sentence, the module docstring), none shared with a source: they state a computation of this roadmap and facts about Mathlib and cite no source. Largest share SedghiGuptaLong2019, 10 of 20 locators, as in the previous review; the diff adds, removes or reorders no layer, so the arrangement was not compared again. GoodfellowBengioCourville2016 was not read.

Research link: Layer 2 is the main theorem of Sedghi–Gupta–Long (2019), whose introduction ties operator norms of layers to generalization bounds (Bartlett et al., 2017) and operator-norm regularization; 4.2 is the one-layer case of the almost-everywhere correctness of backpropagation of Bolte–Pauwels (2020) and Bertoin et al. (2021). Rests on the README's references and SedghiGuptaLong2019 §1.

## Not verifiable

- Goodfellow–Bengio–Courville, §9.5, Eqs. (9.8), (9.11), (9.13) and pages 343, 351: no legal copy could be read in the previous review; not attempted again, since the change does not touch these citations.
- Kakade–Lee §1 (p. 2) and Bolte–Pauwels: cited only in the scope's list of what is not treated; not opened.
- The credits to SciLean and atlas-lean, and the lean4-mlir and TorchLean declarations other than the five spot-checked in the previous review: not opened.

## Source issues

- none

## For the human reviewers

- **Scope.** Five results carry "(Proved here)" and no source locator: "only if" in 1.3, 3.1, 3.2, 4.2, 4.3 (README, Layers 1, 3 and 4). Their routes were checked as proofs in the previous review; no refereed source stating them was found or cited.
- **Scope.** The sources are an arXiv guide (Dumoulin–Visin, not a refereed article), a textbook, and ICLR and NeurIPS conference papers; the refereed research anchor is Sedghi–Gupta–Long for Layer 2.
- **Licence.** The README credits four outside Lean repositories (lean4-mlir BSD-3-Clause by the pull request's author, TorchLean MIT, SciLean, atlas-lean). Two files were opened in the previous review; no statement of `Suggested.lean` matches them, the rest was not compared.
- **Not tested.** GoodfellowBengioCourville2016 could not be read; its locators and its wording were not compared. It is not the source with the largest share.
