# Review of TightBindingDiscreteLatticeAlphaModelDimensionlessGap (pull request #4861 at a9f4008)

**Verdict:** needs changes

**Summary.** Changes are needed: four findings. The Robertson bound of 3.4 is false at `d = 0` as stated (confirmed in Lean); the sublattice anticommutation and the bound `|m| ≤ |E|` are stated twice, on the path and on the cube, although GraphSpectra 1.1 on main owns the sign conjugation for every properly 2-coloured graph; the identification of `C_N(d)` with the maximal-current state, on which the two band theorems of 3.5 rest, is provided by no target and no supplier; and one Check of 10.1 asserts a false sentence. There are six small corrections and two format notes, none blocking. Scope (the main source is a 2026 formalisation, not refereed literature) and a licence question are left to the human reviewers.

## R01 (P1) — The Robertson bound of 3.4 is false at `d = 0`

An implementer cannot prove `robertson_position_current_modeOne` as stated, and the README's second bullet of 3.4 carries no restriction on `d` either (only the third bullet has `2 ≤ d`).

At `d = 0` the vector `modeOneVec 0` lives on `Fin 0`, so both variances are empty sums and the right side is `0`. The left side is `(a · maxCurrent t a 0 / 2)²` with `maxCurrent t a 0 = 2 |a t| cos π = −2 |a t|`, that is `a⁴ t²`. At `a = t = 1` the statement reads `1 ≤ 0`. A copy of the file with

```lean
theorem probe : ¬ ((1 : ℝ) * maxCurrent 1 1 0 / 2) ^ 2 ≤
    diracVariance (positionOpC 1 0) (modeOneVec 0) *
      diracVariance (currentOp 1 1 0) (modeOneVec 0) := by
  simp [diracVariance, diracExpect, maxCurrent, dotProduct]
```

elaborates without error. At `d = 1` the statement holds (`cos (π/2) = 0`, both sides `0`), and for `2 ≤ d` it follows from the third bullet and `C_N(d)² ≥ 1`.

Add `1 ≤ d` (or `2 ≤ d`, as in the third bullet) to the second bullet of 3.4 and to the Lean statement (`Suggested.lean`, line 232), and add `d = 0` as a negative-control Check.

## R02 (P2) — 6.1 and 9.1 restate, on two special graphs, the sign conjugation that GraphSpectra 1.1 owns for every properly 2-coloured graph, and 6.2 and 9.2 prove one bound twice

A roadmap states the general theorem once and cites what a roadmap on main already owns; here the same argument is planned twice ("as in 6.2", line 224) and the owner is not cited.

GraphSpectra 1.1 on main has the item *Sign conjugation* (`signDiagonal_mul_lapMatrix_mul_signDiagonal`): for a proper colouring `c : G.Coloring Bool` with sign matrix `S`, `S L S = Q` over any commutative ring. Since `S D S = D`, this is `S A S = −A`, that is `S A = −A S`. `pathSublattice_mul_adjMatrix` (6.1) and `cubeSublattice_mul_openCubeAdj` (9.1) are its instances at the parity colourings of `P_N` and of `P_N □ P_N □ P_N`. The bound of 6.2 and 9.2 uses nothing else about the graph: from `S A = −A S` and `S² = 1`, `(m S − t A)² = m² + t² A²` (checked numerically on paths `N ≤ 8` and cubes `N ≤ 4`).

State the bound once: for a finite simple graph `G` with a proper colouring `c : G.Coloring Bool` and sign matrix `S`, every eigenvalue `E` of `m S − t A_G` has `|m| ≤ |E|`, *Needs:* GraphSpectra 1.1. Keep the path and the cube as its two instances (their sublattice signs are the colourings), and keep 6.3, which is specific to the odd path.

## R03 (P2) — The identification of `C_N(d)` with the maximal-current state has no provider, and two theorems of 3.5 need it

The Conventions define `C_N(d)` as "the energy–position uncertainty ratio of the maximal-current state", 5.4 reads `mandelstamTammRatio` as a ratio "of the maximal-current state", and 3.5 argues from "the maximal current state already has zero defect". No target states any of this: the only stated bridges are to the mode-one position variance (3.1) and to the position–transport pair in mode one (3.4). The scope section calls the identification "external to this roadmap" and points to physlib, which is neither a pinned library nor a roadmap, so it is a citation and not a supplier.

`velocityBand_eq_empty` and `maxCurrent_mem_velocityBand` cannot be proved without it. For `ψ_x = iˣ · (modeOneVec d)_x`, `a = 1.3`, `t = 0.7`, I computed: `|⟨ψ|J|ψ⟩| / maxCurrent = 1` for `d = 2, …, 8`; `Var_ψ H · Var_ψ X / (a t cos θ_d)² = 1, 1, 1.017028989, 1.037037037` at `d = 2, 3, 4, 5`, equal to `coherenceConstantSq d`; and `uncertaintyDefect t a d ψ = (coherenceConstantSq d − 1)(a t cos θ_d)²` (`0.0092296863` on both sides at `d = 4`). So the band is empty or not according to whether `C_N(d)² = 1`, which is exactly the unowned identity.

Add it as a target of 3.1 or 3.5, on the carriers the file already has: for `2 ≤ d`, with `ψ` the maximal-current vector, `|⟨ψ|J|ψ⟩| = maxCurrent t a d` and `diracVariance (openHamiltonianC t d) ψ * diracVariance (positionOpC a d) ψ = coherenceConstantSq d * (a * t * cos (theta d)) ^ 2`; and list it in the route of the two band theorems.

## R04 (P2) — The negative-control Check of 10.1 asserts that the product of the six plaquette variables of a cube is identically `0`; it is their sum

The sentence is false as written, and a reader who takes it literally gets the wrong reason for the failure of surjectivity.

`plaqVar` takes values in `ZMod 2`. On the six faces of a cube (12 links) the configuration space reaches the value `(1, 1, 1, 1, 1, 1)`: enumeration of all `2¹²` link configurations finds one with every face variable equal to `1`, so the product is `1` there. What vanishes identically is the sum of the six variables (each link lies in two faces). The rest of the Check is right: `plaqVar` is not surjective, `∂S = 0`, and `⟨W(∂S)⟩_β = 1` against `tanh(0.5)⁶ = 0.0097`.

In the Check of 10.1 (line 238), replace "the product of the six plaquette variables is identically `0`" by "the sum of the six plaquette variables is identically `0`" (or: the product of their signs is `1`).

## C01 — The scope section says Tau Ceti has `TauCeti.pathSinVec` and `SimpleGraph.adjMatrix_pathGraph_mulVec_pathSinVec` in `PathGraph/AdjSpectrum.lean`; the pinned Tau Ceti has neither

A reader who follows the pointer (second bullet of "Scope and ownership", line 280) finds nothing: at the pin there is no file `AdjSpectrum.lean`, and `pathSinVec` occurs nowhere in Tau Ceti or Mathlib; `TauCeti/Combinatorics/SimpleGraph/PathGraph.lean` has no sine vector. Say instead that GraphSpectra 2.6 plans the sine eigenvectors in its route to `adjSpectrum_pathGraph`, without naming library declarations. (If a later Tau Ceti gains them, 1.2 becomes their multiple by `-t` and cites them.)

## C02 — Al-Hashimi–Wiese is attached to 3.5, but what it proves is the relation of 3.4

The reference list gives the paper for "minimal position–velocity uncertainty on the lattice, 3.5". Its relation is position–velocity, `Δx Δv ≥ ½ |⟨∂²_p E⟩|` (eq. (2.13)), which for the lattice dispersion of eq. (3.10) reads `Δx Δv ≥ (a²/2) |⟨E⟩|` (eq. (3.11)): this is 3.4's `[X, J] = −i a² H` and its Robertson bound, on the infinite lattice. It has no energy–position defect and no velocity band. Cite it at 3.4 with those equation numbers (3.4 has no source now), and leave 3.5 with its physlib locator.

## C03 — Three "exactly" sentences hold only under hypotheses the text leaves out

In 3.4, "the Robertson bound is an equality exactly at `d = 2, 3`" and the Check "strict for `d ≥ 4`" need `a t ≠ 0`: at `a t = 0` both sides are `0` for every `d`. In 3.5, "empty exactly where `massConstantSq` vanishes" needs `2 ≤ d` and `t, a ≠ 0`: at `d = 1` the band is `Ioc 0 0 = ∅` while `massConstantSq 1 = −1`. Add the hypotheses to the three sentences.

## C04 — `alongX_mul_alongY_comm` and `pathSublattice_mul_self` close with one `simp`

On a copy of the file, `simp [alongX, alongY, ← Matrix.mul_kronecker_mul]` proves the first and `simp [pathSublattice, ← pow_add, ← two_mul]` the second, so as targets they ask an implementer for nothing. The file already marks their neighbours (`cubeSublattice_mul_self`, the Layer 2 identities) as sanity checks of the definitions; mark these two the same way.

## C05 — The open-box statements of 10.4 are not in `Suggested.lean`, and its docstring does not say so

The Summary names "the uniform area law on the open box" among the results, and 10.4 asks to prove, on `[0, A] × [0, B] × [0, C]`, the bound of 12 neighbours, the minimal area `R T`, and the resulting uniform bound. The Lean file states only the abstract `wilsonExpect_le_of_minArea`. Say in the module docstring that the open-box plaquette complex is not defined in the file and that these three statements are README targets only.

## C06 — The description calls Layer 3 "Dimensionless constant `C_N(d)` & Szegő limit"; the head has no Szegő limit

Layer 3 is titled "Dimensionless constant `C_N(d)`, positivity for `d ≥ 4`, and asymptotic limit", and the word Szegő occurs nowhere in the folder. The text that would be right: "Layer 3 (Dimensionless constant `C_N(d)`, positivity for `d ≥ 4`, and asymptotic limit)".

## N01 — Two `*Needs:*` lines omit what their statements use

Layer 3 lists Layer 1 and Mathlib, but the statements of 3.4 and 3.5 use `maxCurrent` of Layer 2 (and 3.5 cites 1.3 and 2.3). Layer 8 lists 1.2 and Mathlib, but 8.3 uses the operators and the ratio of 3.4.

## N02 — Layer 10 has no locator, and "alpha model" is never defined

Wegner (1971) and Osterwalder–Seiler (1978) appear in the reference list only; none of 10.1–10.4 gives a section or equation. The title's "alpha model" is not explained anywhere in the README.

## Questions for the author

- Is `speedThreshold t a 4` exactly `3/2 · |a t|`? Scanning the eigenvectors of `H − λ X` over complex `λ` (these are the zero-defect vectors), the largest `|⟨J⟩|` I found at `d = 4`, `a = t = 1` is `1.49999992`, approached near `λ = ∓1/√3 + i`; I did not prove equality. If it holds, 3.5 could state it as an equality.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.2 `openHamiltonian_mulVec_pathSinVec` | `N = 1..6`, `j = 0..2N+3`, `t = 0.7` | both sides agree to `1e-9`; `j = 0` gives the zero vector | holds |
| 2.1 `tauStep_cancels_lattice_spacing` | `t = 0`; `N = 1` (`cos = 0`); `N = 0` | `a/0 = 0 = 1/0`; both `0`; `cos π = −1`, both `−1/(2|t|)` | holds |
| 2.3 `maxCurrent_four_eq` | `N = 4` | `2 cos(π/5) = 1.6180339887 = φ` | holds |
| 2.4 step-time convention | `|t| cos = 0` | `ħ/(2·0) = 0 = ħ·0` | holds |
| 3.1 values, bridge, iff | `d = 0, 2..12`; `d = 2..299` | `C² = 2, 1, 1, 1.0170289890, 28/27`; bridge to `1e-9`; `C² = 1` only at `2, 3` | holds |
| 3.2 monotone, bounds | `d = 3..3999` | strictly increasing; `1 < C² < 1.2898681337`; `√C²(4) − 1 = 0.00848` | holds |
| 3.3 limit, `deltaInf_pos` | `d = 3999` | `C² = 1.28922` → `π²/3 − 2 = 1.28987`; `δ_∞ = 0.13572` | holds |
| 3.4 commutator | `d = 2..12`, `a = 1.3`, `t = 0.7` | `[X, J] + i a² H = 0` entrywise | holds |
| 3.4 Robertson bound | `d = 0`, `a = t = 1`; `d = 1` | `d = 0`: left `1`, right `0`; `d = 1`: `0 ≤ 0` | false at `d = 0`: R01 |
| 3.4 ratio `= C²·(a·maxCurrent/2)²` | `d = 2..12`; `d = 4` exact values | agree to `1e-9`; `Var X/a² = 0.8027864`, `Var J/(at)² = 0.8291796`, `⟨X⟩ = 5a/2`, `⟨[X,J]⟩ = iφa²t` | holds |
| 3.5 band theorems | `d = 2, 3, 4, 5`, `a = t = 1`, scan of `λ ∈ ℂ` | `v* ≈ 1.0000, 1.4141, 1.5000, 1.7041` against `c = 1, 1.41421, 1.61803, 1.73205` | holds; R03 for the route |
| 3.5 at `a = 0` or `t = 0`, `d = 0, 1` | junk cases | `J = 0`, `v* = 0`, band `Ioc 0 0`; `d = 0`: `Ioc 0 (−2|at|)` | empty; C03 |
| 4.1, 4.2 `connected_bounds`, `connected_le_exp` | spectral expansion; `k = 0` | `Σ_{j≠i0} μ_jᵏ c_j² ∈ [0, λ₁ᵏ Σ_{j≠i0} c_j²]`; `k = 0` equality | holds |
| 5.1 `chainSpectralGap` | `N = 0..5` | `−4, 2, 2, 1.41421, 1, 0.73205` | holds for `2 ≤ N` |
| 5.2 `massConstantSq` | `d = 4` | `0.0170289890 = (94 − 42√5)/5 = (136 − 84φ)/5`; limit `0.28987` | holds |
| 5.3 `latticeUnifiedGap_four_four` | `N = d = 4` | `min(1, 0.01703) = 0.01703 > 0` | holds |
| 5.4 Mandelstam–Tamm | `d = 2, 3, 4`; `C² ≠ 0` | `1, 1, 0.98326`; `1 − 1/C² = (C² − 1)/C²` | holds |
| 6.1, 6.2 | `N = 1..8`, `m = 0.9`, `t = 0.6` | `SA + AS = 0`; `(mS − tA)² − m² − t²A² = 0` | holds; R02 |
| 6.3 | odd `N ≤ 7`; `N = 3`, `t = m = 1` | sine vector has eigenvalue `m`; `det(H + m) ≠ 0`; spectrum `−√3, 1, √3` | holds |
| 7.1, 7.2 | `0 < v ≤ maxCurrent` forces `a t ≠ 0`, `cos > 0` | `τ = |a|/maxCurrent ≤ |a|/v`, equality iff `v = maxCurrent` | holds |
| 8.1, 8.2 | `N = 2, 3, 4`; `(i,j,k) = (1,1,1), (1,2,3), (0,5,2)` | eigen-equation to `1e-9`; `3φ = 4.8541` | holds |
| 8.3 | `N = 2, 3, 4` | commutator `0`; ratio along `x` equals `C²(N)·(a·maxCurrent/2)²` | holds; C04 |
| 9.1, 9.2 | `N = 2, 3, 4` | `S_c A_c + A_c S_c = 0`, `S_c² = 1` | holds; R02 |
| 10.1 area law | `2 × 1` rectangle, `β = 0.4, −0.3, 1.1`; cube | `0.37995 = tanh 0.4`, `0.14436 = tanh² 0.4`; cube `1` against `0.0097` | holds; R04 for the Check |
| 10.2 high-temperature expansion | 300 random complexes, `|P| ≤ 6`, `|L| ≤ 7` | both sides agree to `1e-9`; under surjectivity equal to `tanhᵏ` | holds |
| 10.3 transfer matrix | eigenvectors by hand; `n = 1` | `e^β ± e^{−β}`; ratio `tanh β`; eigenvalues `≥ 0` for `β ≥ 0` | holds |
| 10.4 `wilsonExpect_le_of_minArea` | the same 300 complexes, 20 admissible `(a, t')` each | no violation | holds; C05 |

- Downstream use: TightBindingAlphaModel 1.1 (`CM d = massConstantSq d`, zero at `2, 3`, positive from `4`), 3 clauses: `massConstantSq` → 5.2 definition; values at `2, 3` → `massConstantSq_two`, `_three`; positivity → `massConstantSq_pos` (from 3.2). All in `Suggested.lean`.
- Downstream use: TightBindingAlphaModel 4.1–4.3 (floor, total gap, closing chain), 6 clauses: monotonicity and bounds → 3.2; `massConstantSq_four_eq` → 5.2; `chainSpectralGap_pos` → 5.1; `stringTension_pos`, log-ratio → 10.1, 10.3; staggered bound → 6.2; step bound → 7.1. All present.
- Downstream use: "`C_N(d)` is the uncertainty ratio of the maximal-current state" (Conventions), 3 clauses: closed form → Conventions; mode-one bridge → 3.1; maximal-current identity → no provider (R03).
- Source locators checked against the text: 2 in Al-Hashimi–Wiese (arXiv:0907.5178v1, eqs. (2.13), (3.10)–(3.11)); 8 physlib files opened (declaration names and hypotheses of 3.1, 3.2, 3.3, 3.5, 5.4, Layer 7 confirmed; `uncertaintyRatioSqForm_strictMonoOn` is on `Ici 5` in `n = N + 1`, which is `d ≥ 4` as 3.2 says).
- Library declarations opened at the pin: `Real.cos_pi_div_five` (`Mathlib/Analysis/SpecialFunctions/Trigonometric/Basic.lean`), `Real.goldenRatio` (`Mathlib/NumberTheory/Real/GoldenRatio.lean`), `SimpleGraph.isHermitian_adjMatrix`, `SimpleGraph.pathGraph_adj`, `SimpleGraph.boxProd_adj`, `SimpleGraph.transpose_adjMatrix`, `Matrix.mul_kronecker_mul`, `Matrix.IsHermitian.spectral_theorem`, `Real.continuous_sinc`, `Real.pi_gt_three`, `dotProduct_self_eq_zero`: all present.
- Cross-roadmap citations resolved: GraphSpectra 2.6 (`adjSpectrum_pathGraph`, on main), QuantumFoundations 4.2 (on main), TightBindingAlphaModel 1.1–1.2 and Layer 3, HorizonThermodynamicsAndUnruh Layers 2–3 (both open, cited as consumers only).
- Dependency check: `depcheck: 48 roadmaps, 176 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with 62 `sorry` warnings and nothing else. One-tactic probe on ten statements: seven close (five already marked as sanity checks; the other two are C04), three do not.
- Binders: the six declarations of the Z₂ section whose `DecidableEq`/`Fintype` binders are not in the elaborated type do not use them; nothing changed.
- No file outside the roadmap folder is changed.

Overlap check: read TightBindingAlphaModel, HorizonThermodynamicsAndUnruh, GraphSpectra, QuantumFoundations (and the headings of GibbsMeasuresAndTheIsingModel); the sign conjugation of a 2-coloured graph is owned by GraphSpectra 1.1 (R02); the general Robertson inequality by QuantumFoundations 4.2 (cited); `massConstantSq`, `chainSpectralGap`, `stringTension` by this roadmap, cited by TightBindingAlphaModel.

Source independence: 11 passages compared with 2 sources (Al-Hashimi–Wiese §2.2 and §3.2; eight physlib files, statements only), no prose shared; several Lean identifiers and the formula of `maxCurrent` coincide with physlib; largest share physlib `PhyslibAlpha/CondensedMatter/TightBindingChain`, 8 of 14 locator sites; contents compared with its directories (`Open`, `Current`, `MaxCurrentState`, `VelocityBand`, `Cube`): Layers 1, 2, 3.1–3.3, 3.5 and 8 run parallel to them, Layers 3.4, 4–7, 9 and 10 have no counterpart: independent. The physlib docstrings and the text and contents of Brouwer–Haemers could not be read.

Research link: 3.4 is the lattice case of the position–velocity uncertainty relation of Al-Hashimi and Wiese (2009), read; Layer 10 is Wegner's Z₂ gauge model (1971) with the strong-coupling area law of Osterwalder–Seiler (1978), per the README. The headline constant `C_N(d)` and the velocity band rest on a 2026 physlib formalisation only.

## Not verifiable

- Brouwer–Haemers, §1.3.6, §1.4.4 (p. 9), §1.4.6 (p. 10), Proposition 3.4.1: the book is behind a paywall and no legal copy was found; the locators agree with those GraphSpectra on main gives for the same facts, but the text was not read.
- Kogut–Susskind (1975): no legal copy (publisher page only); cited for the staggered mass term, no locator given.
- Wegner (1971) and Osterwalder–Seiler (1978): no legal copy; Layer 10 gives no locator into either.
- Lieb–Robinson (1972): cited as a pointer only; not fetched.
- physlib: eight files were read for declaration names, statements and hypotheses; their docstrings were not compared word for word, and the `Cube` and `Open` directories were not opened.

Automatic checks set aside as false positives: the name `mandelstamTammRatio_maxCurrentState` in the Source line of 5.4 is a physlib declaration cited as a source, not a claim that `Suggested.lean` declares it.

## Source issues

- **Misprint** in Al-Hashimi–Wiese (arXiv:0907.5178v1) at §2.2, the sentence after eq. (2.13), and §3.2, eq. (3.11): the source says the uncertainty product is at most half the commutator expectation; it should be at least, as in eq. (2.13) itself; affects nothing.

## For the human reviewers

- Scope: the headline objects (`C_N(d)`, the "mass constant" `C_N(d)² − 1`, the "unified lattice gap", the velocity band) have as their only source physlib's `PhyslibAlpha/CondensedMatter/TightBindingChain` (2026, one author); no refereed source cited states them.
- Scope: the README attaches physical readings with no mathematical content to the objects ("Yukawa coupling" in the Conventions, "Closing the model" pointing to horizon bits and a "dark ring" in two open roadmaps by the same author).
- Licence: the 3.5 declarations of `Suggested.lean` (`minUncertainty`, `velocityBand`, `velocityBand_eq_empty`, `maxCurrent_mem_velocityBand`) and `maxCurrent` agree in name and statement with physlib `VelocityBand/Basic.lean`, `VelocityBand/Width.lean`, `Current/SpeedLimit.lean` (Apache-2.0, © 2026 Eduardo Nava-Hernandez).
- Not tested: the physlib docstrings and Brouwer–Haemers' text and table of contents could not be read, so wording and arrangement were checked against statements and directory names only.
