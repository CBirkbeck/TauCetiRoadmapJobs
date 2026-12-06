# Review of SelfAffineCarpets (pull request #3909 at 2483da2)

**Verdict:** accepted

**Summary.** Accepted: this head repairs the one finding of the previous review (the box-counting dimension of a carpet is now target 1.4, with a complete covering-number route, and 3.4 compares `dimH K` with `upperBoxDim K` itself) and its two small corrections and format note. Every statement, route, Check and numerical value was recomputed and holds, and the new route of 1.4 was checked step by step against Mathlib's `coveringNumber`. There is one format note, not blocking, and two licence facts for a human to weigh.

## N01 — The locator of 1.4 leaves out one hypothesis of the theorem it cites

In 1.4 (line 171) Bishop and Peres, Theorem 4.1.1, is said to state the formula "when every row contains a cell"; the theorem also assumes `n > m` (draft p. 120), as the locator of 3.3 says for Theorem 4.2.1. Would read "state it for `n > m` and when every row contains a cell". The target itself is unaffected: its route covers `m = n` and empty rows.

## Verified sound

Previous review, remark by remark:

- R01 (box-counting dimension asserted, never proved): repaired. 1.4 "Prove `boxDim_carpet`: for every carpet `K`, `lowerBoxDim K` and `upperBoxDim K` both equal `b`" (lines 168–217), stated in `Suggested.lean` with the two definitions copied token for token from FractalGeometry 2.1; 3.4 is now `dimH K = upperBoxDim K ↔ HasUniformFibres D`, with 1.4 on its *Needs:* line.
- C01 (telescoping step presented as imported): repaired. "The case needed, `f = S ≥ 0`, is proved here by the following chain" (3.3, line 414); the *Needs:* line lists the two facts on `ℓ` instead of the lemma.
- C02 (`b`-adic, not dyadic): repaired. "Lemma 1.4.1, for the intervals of an integer base on the line" (2.1, line 240).
- N01 (process narrative): repaired. The Scope and the References state what the libraries contain and that McMullen 1984 and Peres 1994 are cited through Bishop and Peres.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 definitions | McMullen pattern `n=3, m=2`; `4×2` pattern; empty `D` | `α=0.630930`, `Z=2.548563`, `γ=1.349684`, `b=1.369070`; `Z=1+√3`, `γ=1.449984`, `b=3/2`; empty: no attractor | agree with README and source p. 121 | none |
| 1.1 copied `IFS`, `IsAttractor`, `upperBoxDim`, `lowerBoxDim` | text against FractalGeometry `Suggested.lean` on main | bodies identical; namespaces differ, so no shared fully qualified name | verbatim | none |
| 1.2 `eq_range_digitMap` | one cell; all cells; coding equation | `(a/(n−1), b/(m−1))`; `[0,1]²`; `(Σ a_(ν+1) n^(−ν−1) + a₀)/n = Σ aᵥ n^(−ν−1)` | hypotheses of FractalGeometry 1.4 (`range_codingMap`) met | none |
| 1.3 `exists_preimage_subset_approxSquare` | `n=3, m=2, k=2`, `U={1/3}×[1/4,1/2]`; empty `U`; `k=0`; empty `D` | diameter exactly `1/4`: 2 columns × prefixes `(0,0),(0,1),(1,0)` = 6; strict: indices within 1, ≤ 2×2 | bound 4 needs strict inequality | none |
| 1.4 `boxDim_carpet` (headline) | McMullen; one row; one column; full grid; one cell; `m=n` | `b=1.369070`; `log 2/log 3`; `1`; `2`; `0` (covering number 1); `log #D/log m`. Enumeration `k≤6`: count `= #D^ℓ R^(k−ℓ)`, `(R/#D)m^(kb) ≤ S_k ≤ m^(kb)` | ball of radius `m^(−k−2)` has diameter `≤ m^(−k)/2`; both bounds hold | N01 (locator) |
| 2.1 `hausdorffMeasure_image_le` | uniform on 6 cells, `s=2`; zero measure; `s=0` | mass `3^(−ℓ)2^(−k) ≥ 2^(−2k)`; bound `9` vs true `1`; `A=∅`; `s=0`: `N` distinct images force `ν(univ) ≥ N` | holds | none |
| 2.2 `measure_le_hausdorffMeasure_image` | `c=0`; `t=0`, `s=0` and `s>0`; point mass; `(1/3,1/2)` | `ν(A)=0`; `λ(U) ≤ 4c`, `λ(U)=0`; hypothesis fails; four squares meet | holds for outer measure | none |
| 3.1 `tendsto_log_measure_approxSquare` | uniform `p`, McMullen; point mass; `m=n` | limit `−0.928066`, ratio `1.338916 < 1.349684`; `0`; `−H(p)` | agree; reduces to source (4.2.6) for `p` constant on rows | none |
| 3.2 `entropy_le_log_mcMullenSum` | McMullen; 2000 random `p`; `m=n`; one cell | `p*=(0.303811, 0.392378, 0.303811)`, sum `1`, value `0.935530 = log Z`; all random values `≤ log Z`; `H(p) ≤ log #D`; `0=0` | holds, equality at `p*` | none |
| 3.3 `dimH_carpet` (headline) | McMullen; `4×2`; Sierpiński; one row; one cell | `1.349684`; `1.449984`; `log 8/log 3 = 1.892789`; `log t/log n`; `0` | exact mass `−k log Z + αS_k − S_ℓ` and chain `S_k(i+1)/k_(i+1) < S_kᵢ/kᵢ − ε/α` rederived | none |
| 3.4 `dimH_eq_upperBoxDim_iff` (headline) | all row-count vectors, `2 ≤ m < n ≤ 6`; `r=(2,2)`; `r=(2,1)`; `m=n=3`, `r=(2,0,1)` | `γ = b` exactly for uniform, `γ < b` otherwise; `1.630930 = 1.630930`; `1.349684 < 1.369070`; `γ = b = 1` non-uniform | iff holds for `m<n`; `m<n` needed | none |
| 4.1 `exists_tendsto_mul_measure_approxSquare` | McMullen, `δ=1/2`, `k=10⁴,10⁵,10⁶` | `Δ=0.0151048`, `Δ'=−0.0258219`, `αΔ+(1−α)Δ'=−1e−16`; `T_k−k log Z=0.584, 3.733, 26.81` vs `0.005k/log²k=0.589, 3.77, 26.2` | `s ≥ 3α^(−1/2)` gives `(s+3)/(αs+3) ≥ α^(−1/2)`; Hoeffding exponent `−2j^(1/2)/M²` | none |
| 4.2 `hausdorffMeasure_carpet_eq_top` (headline) | every `c>0` in 2.2; cover `Eᵢ=K`; `m=n=3` control | `0<λ(A) ≤ 4c m^γ μH[γ](Eᵢ)` for all `c` forces `∞`; control: `3·(1/3)¹=1`, `0<μH[1](K) ≤ diam K` | holds | none |
| Conventions: `ℓ(k)` | `n=3,m=2`, `k=1..4`; `n=4,m=2`; `k ≤ 6` | `0,1,1,2`; `⌊k/2⌋`; `αk−1 < ℓ ≤ αk` | agree | none |

- Source locators checked against the text: 20 of 20 into Bishop and Peres (Theorems 4.1.1, 4.2.1, 4.3.2, 4.4.1, 4.4.2, 4.4.3, Lemmas 1.4.1, 4.5.1, Theorem 4.5.2, equation (4.2.6), the remarks after (4.4.5) and after the proof of 4.4.2, Exercises 4.1, 4.2, 4.3, 4.4, 4.8); bishop-peres-2015 lines 722–729, 5401–5412, 5436–5445, 5534–5551, 5596–5612, 5750–5800, 5834–5837, 5947–5953, 5987–5999, 6033–6062.
- Library declarations opened at the pin: `Metric.coveringNumber` (centres in `A`, `edist ≤ ε`) and `Metric.coveringNumber_anti` in `Mathlib/Topology/MetricSpace/CoveringNumbers.lean`, `hasSubgaussianMGF_of_mem_Icc` (parameter `((b−a)/2)²`), 14 further names by `#check`; `TauCeti.Probability.strong_law_ae_infinitePi` read in `TauCeti/Probability/StrongLaw.lean`. No box-counting dimension, attractor or carpet declaration in pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: FractalGeometry 1.1, 1.3, 1.4, 1.5, 2.1, 3.1, 4.2, 4.4, 5.3 on main (9 of 9); 4.4 is stated for finite-dimensional normed spaces, so it applies to the maximum distance on the plane.
- Dependency check: `depcheck: 51 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: 11 `sorry` warnings and nothing else. Elaborated signatures compared with the README for all 26 declarations: none lost a binder, generality equal (`m ≤ n`; `m < n` in 3.4, 4.1, 4.2).
- One-tactic probe (`rfl`, `simp`, `infer_instance`) on a scratch copy: 0 of 11 theorems close; no padding.
- Downstream use: McMullen's formula (3.3), 5 clauses: `2 ≤ m ≤ n` → binders; pattern → `Finset (Fin n × Fin m)`; carpet → 1.1 with FractalGeometry 1.1; `dimH` → Mathlib; `Z` → 1.1.
- Downstream use: the two dimensions agree exactly for uniform fibres (3.4), 5 clauses: carpet → 1.1; `dimH` → 3.3; box-counting dimension → 1.4 with the copied FractalGeometry 2.1 definitions; uniform fibres → 1.1; `m < n` → binder. Downstream use: infinite measure (4.2), 5 clauses: carpet → 1.1; non-uniform → 1.1; `γ` → 3.3; `μH` → Mathlib; countable cover → statement.

Overlap check: read FractalGeometry, GraphDirectedSystemsAndSchiefsTheorem, DimensionOfMeasuresAndDigitSets, DimensionOfBrownianPaths, ProjectionsSlicesAndKakeya, AnalysisOnTheSierpinskiGasket; nothing shared (FractalGeometry lists self-affine sets as outside and states no box-counting dimension of a self-affine set; DimensionOfMeasuresAndDigitSets owns Billingsley's lemma on the line and lists the form in `ℝᵈ` as outside).

Source independence: 20 locators and 6 further passages (routes of 1.4, 3.3, 4.1, 4.2, the definition of uniform fibres, the docstring of `approxSquare`) compared with 1 source, none shared; largest share bishop-peres-2015, 22 of 26 locators; contents compared with its Chapter 4 (4.1 to 4.5): independent (Layer 2 has no counterpart section, Layer 1 holds the approximate squares the source introduces in 4.2, 4.3 and 4.5 are not layers, and the order is forced by the *Needs:* lines of 3.3, 3.4 and 4.2).

Research link: Layers 3 and 4 are McMullen's 1984 dimension formula and Peres's 1994 theorem on infinite Hausdorff measure, as proved in Bishop and Peres, Chapter 4, whose Section 4.5 names Lalley–Gatzouras, Kenyon–Peres and Barański as the generalisations built on them. Rests on the README's references and on the source read.

## Not verifiable

- McMullen 1984 and Peres 1994: not read; the README cites them through Bishop and Peres and gives no locator into them.
- The outside Lean libraries (google-deepmind/formal-papers, sascha2718/lean-fractal-geometry): the declarations and files named in the Scope were not opened in this round.
- The attribution of the limsup lemma of 3.3 to Kenyon and Peres: no text read.

## Source issues

- **Gap** in bishop-peres-2015 at the proof of Theorem 4.2.1, p. 124: the source says the sum of (4.2.9) along the integer parts of the powers of `1/α` differs from a telescoping series by a convergent series, without proof; it should be justified, for instance by choosing `k_(i+1)` with `⌊α k_(i+1)⌋ = kᵢ` exactly; affects the proof.

## For the human reviewers

- Licence: `carpetMap` and `approxSquare` share their names with declarations of google-deepmind/formal-papers, `PaperLib/Dynamics/IteratedFunctionSystem/BedfordMcMullen.lean` (Apache-2.0, credited in the README Scope); that file was not opened in this round.
- Licence: the main source is the 1 December 2015 draft of Bishop and Peres on the first author's page, not the published book (Cambridge University Press, 2017); the README's theorem and page numbers are the draft's.
