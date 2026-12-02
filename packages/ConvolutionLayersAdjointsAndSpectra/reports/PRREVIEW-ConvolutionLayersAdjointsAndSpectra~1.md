# Review of ConvolutionLayersAdjointsAndSpectra (pull request #3422 at 591adc9)

**Verdict:** accepted

**Summary.** Accepted: no finding. All eleven stated theorems were recomputed by hand on degenerate and small instances (stride `0`, empty kernels and images, `O ≠ C`, even and odd kernels, tight tori, empty windows) and every Check was re-evaluated; the locators into Dumoulin–Visin, Sedghi–Gupta–Long and Bertoin et al. match the texts; `Suggested.lean` elaborates with `sorry` as its only warning and no theorem closes in one tactic. There are two small corrections and one format note, none blocking. Left for a human: the scope (five of the results are proved here with no refereed source stating them), the Goodfellow–Bengio–Courville locators, which could not be read through a legal copy, and the credits to four outside Lean repositories.

## C01 — The last Check of 4.3 does not say which bound attains equality, and for the bound with `q` it is false at a position lying in fewer than `q` windows

In the second Check of 4.3 (line 526), "a position chosen by `m` windows gives `q ≥ m`, and equality in the bound holds at its indicator" reads most naturally as equality in the inequality of the theorem, `Σ_k (…)² ≤ q Σ_i (…)²`. That fails when `m < q`: for the windows `{1}, {1}, {2}` one has `q = 2`, and at the indicator of position `2` the left side is `1` and the right side is `2`. The sentence is true for the intermediate bound of the proof route, `Σ_k (…)² ≤ Σ_i #{k : i ∈ S k} (x i − y i)²` (both sides are `m`), and for the `q`-bound exactly when `m = q`.

Smallest change: "…gives `q ≥ m`, and at the indicator of a position chosen by `q` windows the bound with `L = q` is an equality."

## C02 — Mathlib's `MeasureTheory.convolution` is not single-channel

In Scope and ownership (lines 551–553) the README says that Mathlib's convolutions, `MeasureTheory.convolution` among them, "are single-channel and unstrided", and that Mathlib defines "no multi-channel convolution". At the pin, `MeasureTheory.convolution` (`Mathlib/Analysis/Convolution.lean`, line 401) takes `f : G → E`, `g : G → E'` and a continuous bilinear map `L : E →L[𝕜] E' →L[𝕜] F`, so with matrix-valued `f` and `L` the matrix action it is a multi-channel convolution on any measurable additive group, `ZMod n × ZMod n'` with counting measure included. A reader deciding whether Layer 2 should be built on that definition is told it cannot carry channels.

The ownership stands, since Mathlib has no matrix of this map, no symbol and no spectral or norm statement for it (its norm lemma for block-diagonal matrices, `Matrix.linfty_opNNNorm_blockDiagonal`, is for the `ℓ∞` operator norm, and `Matrix.circulant` is one-dimensional and scalar). Smallest change: say that `MeasureTheory.convolution` is vector-valued through a bilinear map but unstrided, unpadded and without a matrix or spectrum, and drop "single-channel" for it.

## N01 — Form of `Suggested.lean`

The namespace is `ConvolutionLayersAdjointsAndSpectra` where the roadmaps on main use `TauCetiRoadmap.<Name>` (for example `TauCetiRoadmap.RobustnessCertificates`), and the module docstring does not say that `README.md` is the roadmap, that the file states its headline theorems against the pinned APIs, and that every headline is statable (none is missing).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 `conv2d_adjoint` | general term; `kh=2,kw=1,s=2,p=0,h=3,oh=1`; `s=1,h=oh=2`; `kh=0`; `s=0` | Both sides `Σ W[o,c,a,b]·[s i+a−p=u]·x·y`; transpose `(W0 y, W1 y, 0)`; `(W0y0, W1y0+W0y1)` vs unflipped `(W0y0+W1y1, W0y1)`; empty sums `0=0` | true | none |
| 1.1 remark (`s=1`, `p ≤ k−1`) | `k=2,p=0`; `k=3,p=1`; `k=0` | `upsampleRead 1 = padRead`; argument `u+a−(k−1−p)` on both sides; `k=0`: both `0` | true | none |
| 1.1 Check on Relationship 14 | `h=6,k=3,s=2,p=1` | `oh=⌊5/2⌋+1=3`, `a=5 mod 2=1`, `2·2+1+3−2=6=h` | true | none |
| 1.2 `fderiv_conv2dLayer` | direction `(V,β',ξ)`; `O=0` | derivative `Σ g·(conv V x + conv W ξ + β')`; first term `⟨V,kernelGrad⟩`, third `⟨ξ,convTranspose W g⟩` by 1.1; `O=0`: `0` | true | none |
| 1.3 `conv2d_same_adjoint_iff_odd` | `k=1,3` (odd); `k=2,4` (even); `k=0`; `h=0` | odd: `k−1−p=p`; even: `k−1−p=p+1`, one-tap pairings `1` vs `0`; `k=0`, `h=0`: both `0`, identity holds with `k` even | true; positivity needed | none |
| 1.3 Check (`k=2`) | `W[0,0,0,0]=1`, `y=δ_(1,1)`, `h=w=2` | layer is identity; flipped layer gives `y[u+1,v+1]`, value `1` at `(0,0)` vs `0` | true | none |
| 2.1 block diagonalization | entry `(o,(r,t)),(c,(u,v))`; `n=3,K=δ₁`; `n=2` | both sides `e(ur/n)e(vt/n')P(u,v)[o,c]`; `P(u)=e(u/3)`, conjugate fails as `e(1/3)≠e(2/3)`; symbols `K0±K1` | true | none |
| 2.2 charpoly of `MᵀM` | `n=2,n'=1,O=1,C=2`, `K=(δ₀,δ₁)`; degrees; `O=0` | `M` rows `(1,0,0,1),(0,1,1,0)`; `MMᵀ=2·1`, eigenvalues `2,2,0,0`; `P(0)=(1,1)`, `P(1)=(1,−1)`; both `X²(X−2)²`; degree `C n n'` both sides | true | none |
| 2.3 operator norm | example of 2.2; `O=0` or `C=0`; one channel `n'=1` | `‖M‖=√2=‖P(0)‖=‖P(1)‖`; empty matrices: `0=0`; circulant of `r↦K(−r)`, norm `max_u |P(u)|` | true | none |
| 3.1 sup-norm norm | `kh=2,h=1,s=1,p=0,W=(1,1)`; `O=0`; `kh=0`; `s=0`; identity kernel | layer `x↦x`, norm `1`, `L=2`, condition fails (`2>1`); `O=0`: `L=0`, `x=0`; `kh=0`: `L=0`; identity: `L=1` | true; condition needed | none |
| 3.2 `ℓ²` bound | `h=w=1,kh=2,W=(1,−1),p=1,oh=ow=2` on `n=1` and `n=2`; `s=0`; residues of `t₁+a ∈ [−kh+1, h+kh−2]` | left side `2x²`; `n=1`: `σ=0` (fails, `3>2`); `n=2`: symbols `0,2`, `2x²≤4x²`; `s=0`: `9x²>x²`; negative residues `≥ n−kh+1 ≥ h` | true; both hypotheses needed | none |
| 4.1 derivative off ties | one window `{1,2}`, `x=(0,1)`; empty window | near `x`, pool `= y₂`, selection `y↦y₂`; empty window: constant `0`, derivative `0` | true | none |
| 4.2 almost everywhere | `x=(0,0)`, window `{1,2}`; `ι` empty | slopes `1` and `0` along `(t,0)`: no derivative on the tie; tie set is a finite union of hyperplanes, null | true | none |
| 4.3 Lipschitz constants | windows `{1},{1},{2}`; `2×2` stride `1` on `3×3`; `ι=∅`; `κ=∅` | `q=2`, indicator of `1`: `2 = 2·1`; indicator of `2`: `1 < 2`; centre in `4` windows, constant `2`; empty: least `L` is `0=q` | theorem true; second Check ambiguous | C01 |
| `convSymbol`, `fourierMatrix2`, `circularConvMatrix` conventions | `M x(r)=x(r+1)` for `K=δ₁` | row index `r`, column `r'`, entry `K(r'−r)`: cross-correlation; `blockDiagonal` index `(channel, frequency)` matches `kroneckerMap 1 F` | consistent | none |
| `embedKernel` | `W=(1,−1)` on `n=1`, `n=2` | sums to `0` on `n=1`; `(1,−1)` on `n=2` | as stated | none |
| Scope claim on Mathlib's convolution | `MeasureTheory.convolution` at the pin | takes a bilinear `L : E →L E' →L F`: vector-valued, not single-channel | sentence inaccurate | C02 |

- Source locators checked against the text: 16 (DumoulinVisin2018: Relationships 6, 8–14, 9, 10, 14, §4.1, pages 15, 20, 22–26; SedghiGuptaLong2019: Eq. (5), Theorems 2, 5, 6, 8, Lemma 7, footnote 2, §1 p. 2, the remark after Theorem 5; BertoinBolteGerchinovitzPauwels2021: Theorem 1, §2.2). All agree.
- Library declarations opened at the pin: all 59 names of the Mathlib supplier contracts located (direct, `to_additive` or alias forms), among them `Matrix.l2_opNorm_conjTranspose_mul_self` (`Mathlib/Analysis/CStarAlgebra/Matrix.lean:210`), `Matrix.charpoly_units_conj'` (`Mathlib/LinearAlgebra/Matrix/Charpoly/Basic.lean:297`), `Matrix.det_blockDiagonal` (`…/Determinant/Basic.lean:620`), `sign_mul_self` (`Mathlib/Basic/Sign/Basic.lean:115`), `MeasureTheory.Measure.addHaar_submodule` (`…/Lebesgue/EqHaar.lean:172`); Tau Ceti `TauCeti.Neuromanifold.convolution` and `convolutionMatrix_mulVec` (`TauCeti/Geometry/Neuromanifold/Convolution/Basic.lean:117, 127`), index `s·i + j` as the Scope says.
- Duplication by object: no convolution layer, transposed convolution, pooling, block-circulant spectrum or `ℓ²` norm of a block-diagonal matrix in the pinned Mathlib or Tau Ceti; no declaration of `Suggested.lean` shares a name with another roadmap's.
- Cross-roadmap statements resolved on main: SamplingAndDiscreteFourierAnalysis Layer 2 §2.1, LaxEquivalenceAndFiniteDifferenceSchemes Layer 2 §2.2, Neuromanifolds §2.2, RobustnessCertificates §2.1 and its exclusions, NewtonTypeMethodsAndAlgorithmicDifferentiation Layers 7–8; at open heads: EquivariantLayersAndConvolutionalNetworks (remark on group convolutions, Layer 3), NormalizationLayersAndScaleInvariance, SoftmaxCrossEntropyAndAttention. Each is described correctly; none is a supplier.
- Overlap check: read NormalizationLayersAndScaleInvariance, SoftmaxCrossEntropyAndAttention, EquivariantLayersAndConvolutionalNetworks, RobustnessCertificates, LaxEquivalenceAndFiniteDifferenceSchemes, Neuromanifolds; nothing shared (the one-channel one-dimensional cases of 2.1 and 2.3 are owned by SamplingAndDiscreteFourierAnalysis and LaxEquivalenceAndFiniteDifferenceSchemes, the valid one-dimensional convolution by Neuromanifolds, and the README says so). Ownership against open pull requests was checked with the search over all open heads.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no `*Needs:*` line names a roadmap.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: exit 0, 11 `sorry` warnings, nothing else. `#check @name` of all 23 declarations compared with the README: no binder lost, generality equal. One-tactic probe (`simp`, `rfl`, `intros; rfl`, `exact?`) on all 11 theorems: none closes (seven fall through, four exhaust `exact?`).
- Headline theorems: 1.1, 1.2, 1.3, 2.1, 2.2, 2.3, 3.1, 3.2, 4.1, 4.2, 4.3; all statable at the pins and all stated; no padding found. Outside credits spot-checked in two files (TorchLean `NN/Op/Conv.lean`, lean4-mlir `Proofs/Architectures/WindowMax.lean`): the five declarations named exist with the content described, and the statements of `Suggested.lean` are not theirs.

Source independence: 10 passages compared with 3 sources, none shared; largest share SedghiGuptaLong2019, 10 of 20 locators; contents compared with SedghiGuptaLong2019 (§1, §2.1, §2.2, §3, §4) and DumoulinVisin2018 (Chapters 1–5): independent, only Layer 2 meets a single section (§2.2) of the former. GoodfellowBengioCourville2016 was not read.

Research link: Layer 2 is the main theorem of Sedghi–Gupta–Long (2019), whose introduction ties operator norms of layers to generalization bounds (Bartlett et al., 2017) and operator-norm regularization; 4.2 is the one-layer case of the almost-everywhere correctness of backpropagation of Bolte–Pauwels (2020) and Bertoin et al. (2021). Rests on the README's references and SedghiGuptaLong2019 §1.

## Not verifiable

- Goodfellow–Bengio–Courville, §9.5, Eqs. (9.8), (9.11), (9.13) and pages 343, 351: the sources service found no legal copy it may read (the book's web edition is on a host it does not classify), so the equation numbers and pages were not checked.
- Kakade–Lee §1 (p. 2) and Bolte–Pauwels: cited only in the scope's list of what is not treated; not opened.
- The credits to SciLean and atlas-lean, and the lean4-mlir and TorchLean declarations other than the five spot-checked: not opened.

## Source issues

- none

## For the human reviewers

- **Scope.** Five results carry "(Proved here)" and no source locator: "only if" in 1.3, 3.1, 3.2, 4.2, 4.3 (README lines 193, 373, 403, 479, 508). Their routes were checked as proofs; no refereed source stating them was found or cited.
- **Scope.** The sources are an arXiv guide (Dumoulin–Visin, not a refereed article), a textbook, and ICLR and NeurIPS conference papers; the refereed research anchor is Sedghi–Gupta–Long for Layer 2.
- **Licence.** The README credits four outside Lean repositories (lean4-mlir BSD-3-Clause by the pull request's author, TorchLean MIT, SciLean, atlas-lean; lines 589–611). Two files were opened; no statement of `Suggested.lean` matches them, the rest was not compared.
- **Not tested.** GoodfellowBengioCourville2016 could not be read; its two locators (lines 93–94, 159) and its wording were not compared. It is not the source with the largest share.
