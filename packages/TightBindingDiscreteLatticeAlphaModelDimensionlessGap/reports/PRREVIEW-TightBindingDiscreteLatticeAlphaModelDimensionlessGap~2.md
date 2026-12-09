# Review of TightBindingDiscreteLatticeAlphaModelDimensionlessGap (pull request #4861 at 9538e90)

**Verdict:** accepted

**Summary.** Accepted: the four findings of the previous review are repaired and no finding remains. The Robertson bound of 3.4 now carries `2 ≤ d`; the bound `|m| ≤ |E|` is stated once for every properly 2-coloured graph, from GraphSpectra 1.1, with the path and the cube as instances; the identification of `C_N(d)` with the maximal-current state is a target of 3.5 (both new identities hold numerically for `d = 2, …, 8`); and the Check of 10.1 speaks of the sum. Two small corrections, neither blocking. Scope and a licence question remain for the human reviewers.

## C01 — The description was written for the earlier head: it names a declaration that is gone and omits the general bound, its supplier and the maximal-current targets

The Layer 6 bullet lists `staggeredPathHamiltonian_mulVec_dotProduct_self`, which this head removes from `Suggested.lean`, and does not say that the bound is now stated for every properly 2-coloured graph (`coloringSign`, `coloringSign_mul_adjMatrix`, `coloringSign_sub_adjMatrix_mulVec_dotProduct_self`, `abs_le_abs_of_coloringSign_sub_adjMatrix_mulVec`), with the path and the cube as instances. The last sentence, "Suppliers: `GraphSpectra` §2.6 (`adjSpectrum_pathGraph`) and `QuantumFoundations` §4.2 (3.4)", leaves out the supplier Layer 6 now names, `GraphSpectra` 1.1 (`signDiagonal_mul_lapMatrix_mul_signDiagonal`). The 3.5 bullet does not mention `maxCurrentVec` and its two identities, and the 3.4 bullet states the Robertson relation without `2 ≤ d`.

Text that would be right: in Layer 6, replace the removed name by the four general names and add "stated once for a graph with a proper colouring `c : G.Coloring Bool`; the path and the cube (Layer 9) are instances"; in 3.5, add "for `2 ≤ d` the maximal-current state `maxCurrentVec d` has `|⟨J⟩| = maxCurrent` and `Var H · Var X = C_N(d)² (a t cos θ_d)²`"; in 3.4, "for `2 ≤ d`"; and end with "Suppliers: `GraphSpectra` 1.1 and 2.6, `QuantumFoundations` 4.2".

## C02 — In the first bullet of 3.5, the defect of the maximal-current state does not follow from the two identities before it

The bullet (line 105) gives `|⟨ψ|J|ψ⟩| = maxCurrent` and `Var_ψ H · Var_ψ X = C_N(d)² (a t cos θ_d)²`, then says "and so its defect is `(C_N(d)² − 1)(a t cos θ_d)²`". The defect is `‖u‖² ‖w‖² − |⟨u|w⟩|²`, so the step also needs `|⟨u|w⟩|² = (a t cos θ_d)²`: the imaginary part of `⟨u|w⟩` is `∓⟨J⟩/2`, and its real part (the symmetrised covariance of `H` and `X`) must vanish in this state, which is a separate computation. The value is right: at `a = 1.3`, `t = 0.7` I get defect `0.009229686`, `0.023002778`, `0.037793196` at `d = 4, 5, 6`, equal to `(C_N(d)² − 1)(a t cos θ_d)²`, and `0` at `d = 2, 3`. Since the two band theorems use the defect and not the variance product, add to the bullet "and `|⟨u|w⟩| = |a t| cos θ_d` (the symmetrised covariance of `H` and `X` vanishes in `ψ`)", or state the defect identity itself.

## Previous findings

- R01 — repaired: `robertson_position_current_modeOne {d : ℕ} (hd : 2 ≤ d)`; the second bullet of 3.4 reads "for `2 ≤ d`", with `d = 0` as a negative-control Check.
- R02 — repaired: Layer 6 states `coloringSign_mul_adjMatrix` and `abs_le_abs_of_coloringSign_sub_adjMatrix_mulVec` for `c : G.Coloring Bool`, *Needs:* `GraphSpectra` 1.1; 6.1, 9.1, 9.2 are named as instances.
- R03 — repaired: 3.5 defines `maxCurrentVec` and states `abs_diracExpect_currentOp_maxCurrentVec` and `diracVariance_mul_diracVariance_maxCurrentVec` for `2 ≤ d`; the band bullets cite them. The defect step is C02.
- R04 — repaired: "the sum of the six plaquette variables is identically `0` (each link lies in two faces)".
- C01 — repaired: "`GraphSpectra` 2.6 plans those sine eigenvectors in its route to `adjSpectrum_pathGraph`"; GraphSpectra 2.6 on main does name them.
- C02 — repaired: 3.4 carries the Source line with eqs. (2.13), (3.10), (3.11); the reference list attaches the paper to 3.4.
- C03 — repaired: "for `a t ≠ 0`" in the two sentences of 3.4; "for `2 ≤ d` and `t, a ≠ 0`" in 3.5.
- C04 — repaired: both declarations are marked "sanity check of the definitions" in the README and the docstrings.
- C05 — repaired: the module docstring and 10.4 say the three open-box statements are README targets only.
- C06 — repaired: the description names Layer 3 by its title at the head. The description is out of date in other places: C01.
- N01 — repaired: Layer 3 lists Layer 2 and 1.3, 2.3; Layer 8 lists 3.4.
- N02 — repaired: Layer 10 says the two papers are cited for the model only; "Closing the model" explains "alpha model".

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 3.4 `robertson_position_current_modeOne` (`2 ≤ d`) | `d = 0..8`; `(t, a) = (0.7, 1.3), (−0.7, 1.3), (1, −1), (0, 1), (1, 0)` | `d = 4`: `0.915977 ≤ 0.931576`; `d = 2, 3`: equality; `d = 0`: `1.399 ≤ 0` false, now excluded; `a t = 0`: `0 ≤ 0` | holds |
| 3.5 `abs_diracExpect_currentOp_maxCurrentVec` | same grid, `d = 2..8` | `0.91, 1.286934, 1.472411, 1.576166, …` on both sides; `(1, −1)`, `d = 4`: `1.618034`; `J = D (a t A) D*`, `D = diag(iˣ)`, residual `7e-16` | holds |
| 3.5 `diracVariance_mul_diracVariance_maxCurrentVec` | same grid, `d = 2..8` | `0.207025, 0.41405, 0.551228173, 0.644077778, …` on both sides; `a t = 0`: `0 = 0` | holds |
| 3.5 defect of `maxCurrentVec` | `d = 2..8`, `(0.7, 1.3)` and `(1, −1)` | `0, 0, 0.009229686, 0.023002778, …` equal to `(C² − 1)(a t cos θ)²` | holds; C02 for the route |
| 3.5 hypotheses `2 ≤ d` | `d = 0, 1` | `d = 0`: `|⟨J⟩| = 0`, `maxCurrent = −1.82`; `d = 1`: `C²` is `0/0` | excluded by `hd` |
| 6.1 `coloringSign_mul_adjMatrix` | 400 random 2-coloured graphs, `|V| ≤ 8`; improper colouring of `K₂` | `S A + A S = 0` to `2e-15`; improper: `S A + A S = 2A ≠ 0` | holds; properness needed |
| 6.2 general bound | same 400 graphs, random `m, t` | `(m S − t A)² − m² − t² A² = 0` to `2e-15`, so `E² ≥ m²` | holds |
| 6.1, 9.1 instances | parity colouring of `P_N`, `N ≤ 4` | `diag(if odd then −1 else 1) = diag((−1)ˣ)`; sign convention equals that of GraphSpectra 1.1 | holds |
| 10.1 Check | one cube | each link in two faces, so the six variables sum to `0` in `ZMod 2` | holds |

The rows for untouched statements stand as in the previous review, of `a9f4008`.

- Source locators checked against the text: 3 (Al-Hashimi–Wiese, arXiv:0907.5178v1, eqs. (2.13), (3.10), (3.11); its text lines 211, 435, 439).
- Cross-roadmap citations resolved: GraphSpectra 1.1 (*Sign conjugation*, `signDiagonal_mul_lapMatrix_mul_signDiagonal`, on main, same sign convention `if c x then −1 else 1`), GraphSpectra 2.6 (sine vectors in its route, on main), QuantumFoundations 4.2. The pinned Tau Ceti has no `signDiagonal` and no `pathSinVec`.
- Consumer: TightBindingAlphaModel cites 3.2, 5.1, 5.2, 6.2 (`abs_le_abs_of_staggeredPathHamiltonian_mulVec`), 7.1, 10.1, 10.3; every name it cites is still declared.
- Dependency check: `depcheck: 36 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with 66 `sorry` warnings and nothing else. `#check @name` on the seven new or changed declarations: types agree with the README; `coloringSign` keeps only `[DecidableEq V]`, which is all it uses.
- One-tactic probe on `coloringSign_mul_adjMatrix`, `abs_le_abs_of_coloringSign_sub_adjMatrix_mulVec`, `abs_diracExpect_currentOp_maxCurrentVec`: none closes with `simp`.
- No file outside the roadmap folder is changed.

Overlap check: read TightBindingAlphaModel, GraphSpectra, QuantumFoundations; the sign conjugation of a 2-coloured graph is owned by GraphSpectra 1.1 and cited in Layer 6; the general Robertson inequality by QuantumFoundations 4.2 (cited); `massConstantSq`, `chainSpectralGap`, `stringTension` by this roadmap, cited by TightBindingAlphaModel.

Source independence: changed passages only: 4 passages compared with 2 sources (the Source line of 3.4 with Al-Hashimi–Wiese §2.2 and §3.2; the first bullet of 3.5 and the docstrings of the new declarations with physlib's statements as read in the previous review), no prose shared; largest share physlib `PhyslibAlpha/CondensedMatter/TightBindingChain`, as before; no layer added, removed or reordered, so the arrangement was not compared again. The physlib docstrings and the text and contents of Brouwer–Haemers could not be read.

Research link: 3.4 is the lattice case of the position–velocity uncertainty relation of Al-Hashimi and Wiese (2009), read; Layer 10 is Wegner's Z₂ gauge model (1971) with the strong-coupling area law of Osterwalder–Seiler (1978), per the README. The headline constant `C_N(d)` and the velocity band rest on a 2026 physlib formalisation only.

## Not verifiable

- Brouwer–Haemers, §1.3.6, §1.4.4 (p. 9), §1.4.6 (p. 10), Proposition 3.4.1: paywalled, no legal copy found; the locators agree with those GraphSpectra on main gives for the same facts.
- Kogut–Susskind (1975), Wegner (1971), Osterwalder–Seiler (1978): no legal copy; cited for the model only, without a locator.
- physlib: the file `MaxCurrentState/LongChainLimit.lean` was not reopened this round; the name of its maximal-current state was not compared with `maxCurrentVec`.

Automatic checks set aside as false positives: the name `mandelstamTammRatio_maxCurrentState` in the Source line of 5.4 is a physlib declaration cited as a source, not a claim that `Suggested.lean` declares it.

## Source issues

- **Misprint** in Al-Hashimi–Wiese (arXiv:0907.5178v1) at §2.2, the sentence after eq. (2.13), and §3.2, eq. (3.11): the source says the uncertainty product is at most half the commutator expectation; it should be at least, as in eq. (2.13) itself; affects nothing.

## For the human reviewers

- Scope: the headline objects (`C_N(d)`, the "mass constant" `C_N(d)² − 1`, the "unified lattice gap", the velocity band) have as their only source physlib's `PhyslibAlpha/CondensedMatter/TightBindingChain` (2026, one author); no refereed source cited states them.
- Scope: the README attaches physical readings with no mathematical content to the objects ("Yukawa coupling" in the Conventions, "Closing the model" pointing to horizon bits and a "dark ring" in two open roadmaps by the same author).
- Licence: the 3.5 declarations of `Suggested.lean` (`minUncertainty`, `velocityBand`, `velocityBand_eq_empty`, `maxCurrent_mem_velocityBand`) and `maxCurrent` agree in name and statement with physlib `VelocityBand/Basic.lean`, `VelocityBand/Width.lean`, `Current/SpeedLimit.lean` (Apache-2.0, © 2026 Eduardo Nava-Hernandez).
- Not tested: the physlib docstrings and Brouwer–Haemers' text and table of contents could not be read, so wording and arrangement were checked against statements and directory names only.
