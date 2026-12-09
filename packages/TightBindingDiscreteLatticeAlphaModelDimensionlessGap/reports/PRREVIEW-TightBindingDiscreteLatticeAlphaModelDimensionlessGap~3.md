# Review of TightBindingDiscreteLatticeAlphaModelDimensionlessGap (pull request #4861 at 7fbb102)

**Verdict:** accepted

**Summary.** Accepted: this is an incremental re-review of the two lines changed since `9538e90`, and no finding remains. The first bullet of 3.5 now states the covariance step that the defect of the maximal-current state needs, `|⟨u|w⟩| = |a t| cos θ_d` with vanishing real part, and it holds numerically for `d = 2, …, 8` at five parameter pairs; the description has been brought up to this head. No small correction and one format note, not blocking. Scope and a licence question remain for the human reviewers.

## N01 — In the first bullet of 3.5 the sign of the imaginary part is determined, so "∓" can be "−"

In the first bullet of 3.5 (line 105), "the imaginary part of `⟨u|w⟩` is `∓⟨J⟩/2`": with `J = i (H X − X H)` and `⟨u|w⟩` conjugate-linear in `u`, as `uncertaintyDefect` in `Suggested.lean` has it, the imaginary part is `−⟨J⟩/2` for every sign of `t` and `a` (at `t = 0.7`, `a = 1.3`, `d = 4`: `−0.736205465` against `⟨J⟩/2 = 0.736205465`; at `t = −0.7`: `0.736205465` against `−0.736205465`). The statement uses only the modulus, so nothing depends on it; writing `−⟨J⟩/2` would be exact.

## Previous findings

The previous report had no finding (no R item); its two small corrections are accounted for.

- C01 — repaired: the description lists the four general names of Layer 6 with `c : G.Coloring Bool`, `maxCurrentVec` and its two identities in 3.5, "for `2 ≤ d`" in 3.4, and "Suppliers: `GraphSpectra` 1.1 and 2.6, `QuantumFoundations` 4.2".
- C02 — repaired: "Also `|⟨u|w⟩| = |a t| cos θ_d`: the imaginary part of `⟨u|w⟩` is `∓⟨J⟩/2`, and its real part, the symmetrised covariance of `H` and `X`, vanishes in `ψ`. So the defect of `ψ` is `(C_N(d)² − 1)(a t cos θ_d)²`."

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 3.5, first bullet: `|⟨u|w⟩| = |a t| cos θ_d` in `maxCurrentVec d` | `d = 2..8`; `(t, a) = (0.7, 1.3), (−0.7, 1.3), (1, −1), (0, 1), (1, 0)` | `(0.7, 1.3)`: `0.455, 0.643467171, 0.736205465, 0.788083117, …` on both sides; `(1, −1)`, `d = 4`: `0.809016994`; `a t = 0`: `0 = 0` | holds |
| 3.5, first bullet: real part of `⟨u|w⟩` vanishes | same grid | `Re ⟨u|w⟩ = 0` to machine precision in all 35 cases | holds |
| 3.5, first bullet: imaginary part `∓⟨J⟩/2` | same grid | `Im ⟨u|w⟩ = −⟨J⟩/2` in every case: `−0.736205465` vs `0.736205465`; `t → −t`: `0.736205465` vs `−0.736205465` | holds; N01 |
| 3.5, first bullet: defect `(C_N(d)² − 1)(a t cos θ_d)²` | same grid | `(0.7, 1.3)`: `0, 0, 0.009229686, 0.023002778, 0.037793196, 0.052017652, 0.065097533` both sides; `(1, −1)`, `d = 4`: `0.011145618` | holds |
| 3.5, `2 ≤ d` scope of the new sentence | `d = 1` | `u = 0`, `|⟨u|w⟩| = 0 = |a t| cos(π/2)`; `C_N(1)²` is `0/0`, excluded by `2 ≤ d` | consistent |
| 3.5 `abs_diracExpect_currentOp_maxCurrentVec` (cited by the changed text) | same grid, `d = 2..8` | `|⟨J⟩|/2 = |a t| cos θ_d`: `0.455, 0.643467171, 0.736205465, …`, i.e. `|⟨J⟩| = maxCurrent` | holds |

The rows for untouched statements stand as in the previous review, of `9538e90`.

- Changed passages: 1 (the first bullet of 3.5, README line 105); no Lean statement changed; the seeded sample falls in it at 3.5 only.
- Source locators checked against the text: 0 this round (the changed sentence carries none).
- Cross-roadmap citations resolved: none added or changed; the citation tool finds none missing. The two Lean names it lists (`TightBindingChain.maxCurrent`, `TightBindingChain.abs_expectation_current_le`) are physlib names cited as sources.
- Dependency check: `depcheck: 36 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with 66 `sorry` warnings, no error and nothing else; it has no `set_option`.
- No file outside the roadmap folder is changed, against the base or since `9538e90`.
- Pull request text: title and description read against this head; no sentence contradicted (Layer 6 names, 3.4 `2 ≤ d`, 3.5 covariance step, suppliers all agree with the head).

Overlap check: read TightBindingAlphaModel, GraphSpectra, QuantumFoundations (as in the previous review; the change touches no shared object); the sign conjugation of a 2-coloured graph is owned by GraphSpectra 1.1 and cited in Layer 6; the general Robertson inequality by QuantumFoundations 4.2 (cited); `massConstantSq`, `chainSpectralGap`, `stringTension` by this roadmap, cited by TightBindingAlphaModel.

Source independence: changed passages only: 1 passage compared (the first bullet of 3.5; it cites no source and its added sentences are a computation in the roadmap's own notation; physlib's docstrings could not be read to compare), none shared; largest share physlib `PhyslibAlpha/CondensedMatter/TightBindingChain`, as before; no layer added, removed or reordered, so the arrangement was not compared again. The physlib docstrings and the text and contents of Brouwer–Haemers could not be read.

Research link: 3.4 is the lattice case of the position–velocity uncertainty relation of Al-Hashimi and Wiese (2009), read; Layer 10 is Wegner's Z₂ gauge model (1971) with the strong-coupling area law of Osterwalder–Seiler (1978), per the README. The headline constant `C_N(d)` and the velocity band rest on a 2026 physlib formalisation only.

## Not verifiable

- physlib `VelocityBand/Basic.lean` and `VelocityBand/Width.lean` (the Source line of 3.5, in the seeded sample): not reopened this round; the changed sentence was checked by computation, not against physlib.
- Brouwer–Haemers, §1.3.6, §1.4.4 (p. 9), §1.4.6 (p. 10), Proposition 3.4.1: paywalled, no legal copy found; untouched by the change.
- Kogut–Susskind (1975), Wegner (1971), Osterwalder–Seiler (1978): no legal copy; cited for the model only, without a locator.

Automatic checks set aside as false positives: the name `mandelstamTammRatio_maxCurrentState` in the Source line of 5.4 is a physlib declaration cited as a source, not a claim that `Suggested.lean` declares it.

## Source issues

- none

## For the human reviewers

- Scope: the headline objects (`C_N(d)`, the "mass constant" `C_N(d)² − 1`, the "unified lattice gap", the velocity band) have as their only source physlib's `PhyslibAlpha/CondensedMatter/TightBindingChain` (2026, one author); no refereed source cited states them.
- Scope: the README attaches physical readings with no mathematical content to the objects ("Yukawa coupling" in the Conventions, "Closing the model" pointing to horizon bits and a "dark ring" in two open roadmaps by the same author).
- Licence: the 3.5 declarations of `Suggested.lean` (`minUncertainty`, `velocityBand`, `velocityBand_eq_empty`, `maxCurrent_mem_velocityBand`) and `maxCurrent` agree in name and statement with physlib `VelocityBand/Basic.lean`, `VelocityBand/Width.lean`, `Current/SpeedLimit.lean` (Apache-2.0, © 2026 Eduardo Nava-Hernandez).
- Not tested: the physlib docstrings and Brouwer–Haemers' text and table of contents could not be read, so wording and arrangement were checked against statements and directory names only.
